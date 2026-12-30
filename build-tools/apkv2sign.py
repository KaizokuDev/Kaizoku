#!/usr/bin/env python3
"""
Minimal APK Signature Scheme v2 signer.
Builds a v2 APK Signing Block and splices it into an existing, already
zip-aligned, v1(jar)-signed APK. Used where apksigner/zipalign from the
Android SDK build-tools are not available.

Format reference: https://source.android.com/docs/security/features/apksigning/v2

Verified encoding (digests/certs/signatures are each a two-level
length-prefixed sequence; the signers list is too):
  v2_block_value        = LP( signers_sequence_content )
  signers_sequence_content = LP( signer )                 # one signer
  signer                = LP(signed_data) + LP(signatures_field_content) + LP(public_key_der)
  signed_data           = LP(digests_field_content) + LP(certs_field_content) + LP(attrs_field_content)
  digests_field_content = LP( algo_id(u32) + LP(digest) )  # one digest entry
  certs_field_content   = LP( cert_der )                   # one cert entry
  signatures_field_content = LP( algo_id(u32) + LP(signature) )  # one sig entry
LP(x) = u32(len(x)) + x
"""
import struct
import hashlib
import sys

from cryptography.hazmat.primitives import hashes, serialization
from cryptography.hazmat.primitives.asymmetric import padding
from cryptography.hazmat.primitives.serialization import load_pem_private_key

APK_SIG_BLOCK_MAGIC = b"APK Sig Block 42"
V2_BLOCK_ID = 0x7109871A
SIGNATURE_ALGORITHM_ID = 0x0103  # RSASSA-PKCS1-v1_5 with SHA2-256, 2048+ modulus
CHUNK_SIZE = 1024 * 1024


def chunk_digests_sha256(data_sources):
    """Per the real apksig algorithm: EACH of the given data sources (e.g.
    contents / central-directory / EOCD) is chunked INDEPENDENTLY into
    1MB pieces, with its own short final chunk. Chunks never span a
    source boundary -- this is the part that's easy to get wrong by
    instead treating all sources as one continuous byte stream."""
    chunk_hashes = []
    num_chunks = 0

    for src in data_sources:
        offset = 0
        n = len(src)
        if n == 0:
            continue
        while offset < n:
            piece = src[offset:offset + CHUNK_SIZE]
            offset += len(piece)
            h = hashlib.sha256()
            h.update(b"\xa5")
            h.update(struct.pack("<I", len(piece)))
            h.update(piece)
            chunk_hashes.append(h.digest())
            num_chunks += 1

    top = hashlib.sha256()
    top.update(b"\x5a")
    top.update(struct.pack("<I", num_chunks))
    for ch in chunk_hashes:
        top.update(ch)
    return top.digest()


def u32(n):
    return struct.pack("<I", n)


def u64(n):
    return struct.pack("<Q", n)


def length_prefixed(b):
    return u32(len(b)) + b


def build_signed_data(digest, cert_der):
    digest_entry = u32(SIGNATURE_ALGORITHM_ID) + length_prefixed(digest)
    digests_field_content = length_prefixed(digest_entry)
    certs_field_content = length_prefixed(cert_der)
    attrs_field_content = b""
    signed_data = (
        length_prefixed(digests_field_content)
        + length_prefixed(certs_field_content)
        + length_prefixed(attrs_field_content)
    )
    return signed_data


def rsa_pkcs1v15_sha256_sign(priv_key, data):
    return priv_key.sign(data, padding.PKCS1v15(), hashes.SHA256())


def build_v2_block(signed_data, signature, public_key_der):
    sig_entry = u32(SIGNATURE_ALGORITHM_ID) + length_prefixed(signature)
    signatures_field_content = length_prefixed(sig_entry)

    signer = (
        length_prefixed(signed_data)
        + length_prefixed(signatures_field_content)
        + length_prefixed(public_key_der)
    )
    signers_sequence_content = length_prefixed(signer)
    v2_block_value = length_prefixed(signers_sequence_content)
    return v2_block_value


def build_signing_block(id_value_pairs):
    pairs_bytes = b""
    for pair_id, value in id_value_pairs:
        entry = u32(pair_id) + value
        pairs_bytes += u64(len(entry)) + entry

    block_size_value = len(pairs_bytes) + 8 + 16
    return u64(block_size_value) + pairs_bytes + u64(block_size_value) + APK_SIG_BLOCK_MAGIC


def sign_apk_v2(in_path, out_path, priv_key_pem_path, cert_der_path):
    with open(priv_key_pem_path, "rb") as f:
        priv_key = load_pem_private_key(f.read(), password=None)
    with open(cert_der_path, "rb") as f:
        cert_der = f.read()

    pub_key = priv_key.public_key()
    public_key_der = pub_key.public_bytes(
        encoding=serialization.Encoding.DER,
        format=serialization.PublicFormat.SubjectPublicKeyInfo,
    )

    with open(in_path, "rb") as f:
        data = f.read()

    eocd_sig = b"\x50\x4b\x05\x06"
    idx = data.rfind(eocd_sig)
    if idx == -1:
        raise RuntimeError("EOCD not found")
    eocd = data[idx:]
    (sig, disk_no, cd_disk, disk_entries, total_entries,
     cd_size, cd_offset, comment_len) = struct.unpack("<IHHHHIIH", eocd[:22])

    cd_start = cd_offset
    cd_bytes = data[cd_start:cd_start + cd_size]
    contents = data[:cd_start]

    # --- pass 1: provisional digest, to learn the signing block's size ---
    digest = chunk_digests_sha256([contents, cd_bytes, eocd])

    signed_data_provisional = build_signed_data(digest, cert_der)
    sig_provisional = rsa_pkcs1v15_sha256_sign(priv_key, signed_data_provisional)
    v2_value_provisional = build_v2_block(signed_data_provisional, sig_provisional, public_key_der)
    signing_block_provisional = build_signing_block([(V2_BLOCK_ID, v2_value_provisional)])
    signing_block_len = len(signing_block_provisional)

    # block_start: where the APK Signing Block begins once inserted --
    # i.e. right after "contents" (where the un-signed CD used to sit).
    block_start = len(contents)
    # Real on-disk EOCD: cd-offset field must be the CD's true physical
    # location after insertion (right after the signing block), so that
    # ordinary zip readers can still find the central directory.
    new_cd_offset = block_start + signing_block_len
    real_eocd = struct.pack(
        "<IHHHHIIH",
        sig, disk_no, cd_disk, disk_entries, total_entries,
        cd_size, new_cd_offset, comment_len,
    ) + eocd[22:]

    # EOCD used ONLY for the digest: per the real apksig algorithm, the
    # cd-offset field here must instead equal the APK Signing Block's OWN
    # start offset (block_start), not the CD's real post-insertion offset.
    # ("For the purposes of integrity verification, ZIP End of Central
    # Directory's field Start of Central Directory must be considered to
    # point to the offset of the APK Signing Block.") This copy is never
    # written to the file -- it exists only to feed the digest.
    digest_eocd = struct.pack(
        "<IHHHHIIH",
        sig, disk_no, cd_disk, disk_entries, total_entries,
        cd_size, block_start, comment_len,
    ) + eocd[22:]

    # --- pass 2: real digest uses contents + CD + the digest-only EOCD ---
    digest_final = chunk_digests_sha256([contents, cd_bytes, digest_eocd])
    signed_data = build_signed_data(digest_final, cert_der)
    signature = rsa_pkcs1v15_sha256_sign(priv_key, signed_data)
    v2_value = build_v2_block(signed_data, signature, public_key_der)
    signing_block = build_signing_block([(V2_BLOCK_ID, v2_value)])
    assert len(signing_block) == signing_block_len, "digest-size feedback loop didn't converge"

    out = contents + signing_block + cd_bytes + real_eocd
    with open(out_path, "wb") as f:
        f.write(out)

    return {
        "contents_len": len(contents),
        "signing_block_len": len(signing_block),
        "cd_len": len(cd_bytes),
        "new_cd_offset": new_cd_offset,
        "out_size": len(out),
    }


if __name__ == "__main__":
    in_path, out_path, key_pem, cert_der = sys.argv[1:5]
    info = sign_apk_v2(in_path, out_path, key_pem, cert_der)
    print(info)
