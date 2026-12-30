package com.kaizo.lol;

import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;

import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

final class Pvm {

    static final int NOP = 0x0;
    static final int PUSH = 0x1;
    static final int POP = 0x2;
    static final int ADD = 0x3;
    static final int XOR = 0x4;
    static final int ROL = 0x5;
    static final int LOAD = 0x6;
    static final int STORE = 0x7;
    static final int JZ = 0x8;
    static final int EMIT = 0x9;
    static final int HALT = 0xa;

    private static final int OPS = 0xb;
    private static final int MEM = 0x200;
    private static final int MAX_STEPS = 0x1e8480;
    private static final byte[] MAGIC = "GRPVM1\u0000\u0000".getBytes(StandardCharsets.US_ASCII);

    static final class Image {
        final byte[] program;
        final int[] canon;
        final byte[] salt;

        Image(byte[] program, int[] canon, byte[] salt) {
            this.program = program;
            this.canon = canon;
            this.salt = salt;
        }
    }

    private Pvm() {}

    static Image open(byte[] blob, byte[] key) throws Exception {
        if (blob == null || blob.length < 0x50) throw new IllegalArgumentException("pvm: short blob");
        for (int i = 0; i < MAGIC.length; i++) {
            if (blob[i] != MAGIC[i]) throw new IllegalArgumentException("pvm: bad magic");
        }
        int ops = blob[8] & 0xff;
        if (ops != OPS) throw new IllegalArgumentException("pvm: bad opcode count");
        int[] canon = new int[0x100];
        Arrays.fill(canon, -1);
        for (int i = 0; i < ops; i++) {
            int op = blob[9 + i] & 0xff;
            if (canon[op] != -1) throw new IllegalArgumentException("pvm: duplicate opcode");
            canon[op] = i;
        }
        int off = 9 + ops;
        int saltEnd = off + 0x20;
        byte[] salt = Arrays.copyOfRange(blob, off, saltEnd);
        int ivEnd = saltEnd + 0xc;
        byte[] iv = Arrays.copyOfRange(blob, saltEnd, ivEnd);
        byte[] aad = Arrays.copyOfRange(blob, 0, ivEnd);
        byte[] body = Arrays.copyOfRange(blob, ivEnd, blob.length);

        byte[] tag = "groot.pvm.rest.v1".getBytes(StandardCharsets.US_ASCII);
        ByteArrayOutputStream mix = new ByteArrayOutputStream();
        mix.write(tag, 0, tag.length);
        mix.write(salt, 0, salt.length);
        mix.write(key, 0, key.length);
        byte[] dk = MessageDigest.getInstance("SHA-256").digest(mix.toByteArray());

        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE, new SecretKeySpec(dk, "AES"), new GCMParameterSpec(0x80, iv));
        cipher.updateAAD(aad);
        byte[] program = cipher.doFinal(body);
        Arrays.fill(dk, (byte) 0);
        return new Image(program, canon, salt);
    }

    static byte[] run(Image img) throws Exception {
        return run(img.program, img.canon);
    }

    static byte[] run(byte[] prog, int[] canon) throws Exception {
        int[] stack = new int[0x40];
        int[] mem = new int[MEM];
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        int pc = 0;
        int sp = 0;
        for (int step = 1; step <= MAX_STEPS; step++) {
            if (pc < 0 || pc >= prog.length) throw new IllegalStateException("pvm: pc out of range");
            int next = pc + 1;
            int op = canon[prog[pc] & 0xff];
            switch (op) {
                case NOP:
                    pc = next;
                    break;
                case PUSH: {
                    if (sp >= 0x40 || next + 4 > prog.length) throw new IllegalStateException("pvm: bad push");
                    stack[sp] = u32(prog, next);
                    sp++;
                    pc = next + 4;
                    break;
                }
                case POP:
                    sp--;
                    pc = next;
                    break;
                case ADD: {
                    int a = stack[--sp];
                    stack[sp - 1] = stack[sp - 1] + a;
                    pc = next;
                    break;
                }
                case XOR: {
                    int a = stack[--sp];
                    stack[sp - 1] = stack[sp - 1] ^ a;
                    pc = next;
                    break;
                }
                case ROL: {
                    int a = stack[--sp];
                    stack[sp - 1] = Integer.rotateLeft(stack[sp - 1], a & 0x1f);
                    pc = next;
                    break;
                }
                case LOAD: {
                    int idx = stack[sp - 1] & 0x1ff;
                    stack[sp - 1] = mem[idx];
                    pc = next;
                    break;
                }
                case STORE: {
                    int addr = stack[--sp];
                    int val = stack[--sp];
                    mem[addr & 0x1ff] = val;
                    pc = next;
                    break;
                }
                case JZ: {
                    int target = u16(prog, next);
                    next += 2;
                    int cond = stack[--sp];
                    if (cond == 0) {
                        if (target < 0 || target >= prog.length) throw new IllegalStateException("pvm: bad jump");
                        pc = target;
                    } else {
                        pc = next;
                    }
                    break;
                }
                case EMIT: {
                    int b = stack[--sp] & 0xff;
                    out.write(b);
                    pc = next;
                    break;
                }
                case HALT:
                    return out.toByteArray();
                default:
                    throw new IllegalStateException("pvm: bad opcode");
            }
        }
        throw new IllegalStateException("pvm: too many steps");
    }

    private static int u16(byte[] b, int i) {
        return ((b[i] & 0xff) << 8) | (b[i + 1] & 0xff);
    }

    private static int u32(byte[] b, int i) {
        return ((b[i] & 0xff) << 24) | ((b[i + 1] & 0xff) << 16) | ((b[i + 2] & 0xff) << 8) | (b[i + 3] & 0xff);
    }
}
