package com.kaizo.lol;

import com.trinadhthatakula.wadb.WadbShellResult;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.TimeUnit;

final class Shell {

    static final class Out {
        final String text;
        final int code;

        Out(String text, int code) {
            this.text = text;
            this.code = code;
        }

        boolean ok() {
            return code == 0;
        }
    }

    private Shell() {}

    static boolean haveRoot() {
        Out o = run(true, "id -u");
        if (o.ok() && o.text.trim().startsWith("0")) return true;
        if (!Adb.connected()) return false;
        try {
            WadbShellResult r = Adb.shell("su -c 'id -u' 2>/dev/null", 8000);
            return r.getExitCode() == 0 && r.getStdout() != null && r.getStdout().trim().startsWith("0");
        } catch (Exception e) {
            return false;
        }
    }

    private static String quote(String s) {
        s = s.replace("'", "'\\''");
        return "'" + s + "'";
    }

    static Out run(boolean root, String cmd) {
        if (!root) return runCommand(new String[]{"sh", "-c", cmd}, false);
        Out o1 = runCommand(new String[]{"su", "-c", cmd}, true);
        if (o1.code != -1 || !o1.text.startsWith("su:")) return o1;
        Out o2 = runCommand(new String[]{"/system/bin/su", "-c", cmd}, true);
        if (o2.code != -1 || !o2.text.startsWith("su:")) return o2;
        Out adb = runViaAdb(cmd);
        if (adb != null) return adb;
        return o1;
    }

    private static Out runCommand(String[] cmd, boolean asSu) {
        int code = -1;
        Process proc = null;
        try {
            ProcessBuilder pb = new ProcessBuilder(cmd);
            pb.redirectErrorStream(true);
            proc = pb.start();
            StringBuilder sb = new StringBuilder();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(proc.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = br.readLine()) != null) {
                    sb.append(line).append('\n');
                    if (sb.length() > 0x61a80) {
                        sb.append("(cut off)\n");
                        break;
                    }
                }
            }
            if (!proc.waitFor(25, TimeUnit.SECONDS)) {
                proc.destroy();
                return new Out(sb + "(it took too long, stopped)\n", code);
            }
            return new Out(sb.toString(), proc.exitValue());
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            if (proc != null) proc.destroy();
            return new Out("(stopped)\n", code);
        } catch (IOException e) {
            String msg = asSu ? "su: no root on this headset\n" : "sh: could not start: " + e.getMessage() + "\n";
            return new Out(msg, code);
        }
    }

    private static Out runViaAdb(String cmd) {
        if (!Adb.connected()) return null;
        try {
            String full = "su -c " + quote(cmd) + " 2>&1";
            WadbShellResult r = Adb.shell(full, 0x7530);
            String out = r.getStdout();
            if (out == null) out = "";
            String err = r.getStderr();
            String text = (err == null || err.isEmpty()) ? out : out + err;
            return new Out(text, r.getExitCode());
        } catch (Exception e) {
            return null;
        }
    }
}
