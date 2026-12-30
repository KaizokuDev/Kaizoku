#!/usr/bin/env python3
"""Hand-rolled zipalign: 4-byte-aligns the data of every STORED (uncompressed)
entry so resources.arsc / uncompressed native libs can be mmap'd. Rewrites the
whole archive (local headers + data + central directory + EOCD) from scratch
rather than patching in place, since inserted padding shifts every later
offset.
"""
import struct
import sys
import zipfile

ALIGN = 4


def align_apk(in_path, out_path, align=ALIGN):
    zin = zipfile.ZipFile(in_path, "r")
    infos = zin.infolist()

    out = open(out_path, "wb")
    central_entries = []

    for info in infos:
        data = zin.read(info.filename)
        name_bytes = info.filename.encode("utf-8")
        is_stored = info.compress_type == zipfile.ZIP_STORED

        # Local header is: 30 bytes fixed + name + extra
        # We need (offset_of_local_header + 30 + len(name) + len(extra)) % align == 0
        # when stored, so data starts aligned.
        base_extra = info.extra or b""
        offset = out.tell()
        header_fixed_len = 30
        if is_stored:
            unpadded_data_start = offset + header_fixed_len + len(name_bytes) + len(base_extra)
            pad_len = (-unpadded_data_start) % align
            extra = base_extra + b"\x00" * pad_len
        else:
            extra = base_extra

        mtime_dos = info.date_time
        dostime = ((mtime_dos[0] - 1980) << 9) | (mtime_dos[1] << 5) | mtime_dos[2]
        dosdate = (mtime_dos[3] << 11) | (mtime_dos[4] << 5) | (mtime_dos[5] // 2)

        crc = info.CRC
        comp_size = info.compress_size if info.compress_type != zipfile.ZIP_STORED else len(data)
        if info.compress_type == zipfile.ZIP_STORED:
            comp_size = len(data)
            compressed_data = data
        else:
            compressed_data = None  # we'll just re-store what zipfile already compressed via read()+write path below

        # Simplify: always re-derive compressed bytes ourselves to keep CRC/sizes consistent.
        import zlib
        if info.compress_type == zipfile.ZIP_DEFLATED:
            co = zlib.compressobj(9, zlib.DEFLATED, -15)
            compressed_data = co.compress(data) + co.flush()
            comp_size = len(compressed_data)
        else:
            compressed_data = data
            comp_size = len(data)

        uncomp_size = len(data)
        crc = zlib.crc32(data) & 0xFFFFFFFF

        local_header = struct.pack(
            "<4sHHHHHIIIHH",
            b"PK\x03\x04",
            20,  # version needed
            0,  # flags
            info.compress_type,
            dostime,
            dosdate,
            crc,
            comp_size,
            uncomp_size,
            len(name_bytes),
            len(extra),
        )
        local_header_offset = out.tell()
        out.write(local_header)
        out.write(name_bytes)
        out.write(extra)
        out.write(compressed_data)

        central_entries.append({
            "name": name_bytes,
            "extra": base_extra,  # keep central dir extra minimal/original (not padded)
            "comment": (info.comment or b""),
            "compress_type": info.compress_type,
            "dostime": dostime,
            "dosdate": dosdate,
            "crc": crc,
            "comp_size": comp_size,
            "uncomp_size": uncomp_size,
            "offset": local_header_offset,
            "external_attr": info.external_attr,
            "create_version": info.create_version,
        })

    cd_start = out.tell()
    for e in central_entries:
        rec = struct.pack(
            "<4sHHHHHHIIIHHHHHII",
            b"PK\x01\x02",
            e["create_version"],
            20,
            0,
            e["compress_type"],
            e["dostime"],
            e["dosdate"],
            e["crc"],
            e["comp_size"],
            e["uncomp_size"],
            len(e["name"]),
            len(e["extra"]),
            len(e["comment"]),
            0,  # disk number start
            0,  # internal attrs
            e["external_attr"],
            e["offset"],
        )
        out.write(rec)
        out.write(e["name"])
        out.write(e["extra"])
        out.write(e["comment"])
    cd_end = out.tell()
    cd_size = cd_end - cd_start

    eocd = struct.pack(
        "<4sHHHHIIH",
        b"PK\x05\x06",
        0, 0,
        len(central_entries),
        len(central_entries),
        cd_size,
        cd_start,
        0,
    )
    out.write(eocd)
    out.close()
    zin.close()


if __name__ == "__main__":
    align_apk(sys.argv[1], sys.argv[2])
    print(f"aligned -> {sys.argv[2]}")
