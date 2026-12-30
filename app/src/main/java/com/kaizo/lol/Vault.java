package com.kaizo.lol;

import android.content.Context;
import android.content.res.AssetManager;
import android.os.Looper;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.Arrays;

import javax.crypto.Cipher;
import javax.crypto.spec.GCMParameterSpec;
import javax.crypto.spec.SecretKeySpec;

final class Vault {

    private static final int KEY_LEN = 0x20;
    private static byte[] contentKey;
    private static boolean open;

    private Vault() {}

    static synchronized void close() {
        if (contentKey != null) Arrays.fill(contentKey, (byte) 0);
        contentKey = null;
        open = false;
    }

    private static boolean known(String id) {
        for (String p : Gen.PROFILES) {
            if (p.equals(id)) return true;
        }
        return false;
    }

    static synchronized boolean open(Context ctx) {
        requireWorker();
        if (open) return true;
        try {
            byte[] blob = readAsset(ctx, "vault/pvm.bin");
            Pvm.Image img = Pvm.open(blob, Gen.WRAP);
            byte[] out = Pvm.run(img);
            if (out.length != KEY_LEN) {
                Arrays.fill(out, (byte) 0);
                throw new IOException("vault output is not a payload key");
            }
            contentKey = out;
            open = true;
            return true;
        } catch (Exception e) {
            close();
            return false;
        }
    }

    static byte[] payload(Context ctx, String profile, String name) throws IOException {
        requireWorker();
        if (!known(profile)) throw new IOException("Unknown payload profile: " + profile);
        if (name == null || name.isEmpty() || name.contains("/") || name.contains("\\"))
            throw new IOException("Bad payload file name.");
        byte[] key;
        synchronized (Vault.class) {
            if (!open || contentKey == null) throw new IOException("Kaizoku is locked.");
            key = contentKey.clone();
        }
        String aadStr = profile + "/" + name;
        try {
            byte[] blob = readAsset(ctx, "vault/" + profile + "/" + name + ".vlt");
            if (blob.length < 0x20 || blob[0] != 0x47 || blob[1] != 0x52 || blob[2] != 0x56 || blob[3] != 0x31)
                throw new IOException("A protected payload file is damaged.");
            byte[] iv = Arrays.copyOfRange(blob, 4, 0x10);
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(Cipher.DECRYPT_MODE, new SecretKeySpec(key, "AES"), new GCMParameterSpec(0x80, iv));
            cipher.updateAAD(aadStr.getBytes(StandardCharsets.UTF_8));
            return cipher.doFinal(blob, 0x10, blob.length - 0x10);
        } catch (IOException e) {
            throw e;
        } catch (Exception e) {
            throw new IOException("A protected payload file is damaged.");
        } finally {
            Arrays.fill(key, (byte) 0);
        }
    }

    static Profile profile(Context ctx, String id) throws IOException {
        requireWorker();
        if (!known(id)) throw new IOException("Unknown payload profile: " + id);
        String text = new String(payload(ctx, id, "profile.txt"), StandardCharsets.UTF_8);
        return Profile.parse(id, text);
    }

    static String[] profileIds() {
        return Gen.PROFILES.clone();
    }

    private static byte[] readAsset(Context ctx, String path) throws IOException {
        InputStream in = ctx.getAssets().open(path);
        try {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[0x10000];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            return out.toByteArray();
        } finally {
            if (in != null) in.close();
        }
    }

    private static void requireWorker() {
        if (Looper.myLooper() == Looper.getMainLooper())
            throw new IllegalStateException("Kaizoku's vault must run on a background thread.");
    }
}
