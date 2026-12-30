package com.kaizo.lol;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

final class Profile {

    private static final String[] KEYS = {"name", "codename", "kernel", "build", "runner", "args", "ctype", "code"};

    final String id;
    final String name;
    final String codename;
    final String kernel;
    final String build;
    final String runner;
    final String args;
    final long ctype;
    final String code;

    private Profile(String id, String name, String codename, String kernel, String build,
                    String runner, String args, long ctype, String code) {
        this.id = id;
        this.name = name;
        this.codename = codename;
        this.kernel = kernel;
        this.build = build;
        this.runner = runner;
        this.args = args;
        this.ctype = ctype;
        this.code = code;
    }

    static Profile parse(String id, String text) throws IOException {
        if (id == null || !id.matches("[a-z0-9][a-z0-9._-]{0,47}"))
            throw new IOException("bad profile id: " + id);
        String tag = "profile " + id;
        Map<String, String> map = new HashMap<>();
        for (String raw : text.split("\n")) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            int eq = line.indexOf('=');
            if (eq <= 0) throw new IOException(tag + ": line is not key=value: " + line);
            String key = line.substring(0, eq).trim();
            String val = line.substring(eq + 1).trim();
            if (map.put(key, val) != null) throw new IOException(tag + ": duplicate key " + key);
        }
        for (String k : KEYS) {
            String v = map.get(k);
            if (v == null || v.isEmpty()) throw new IOException(tag + ": missing " + k);
        }
        if (map.size() != KEYS.length) throw new IOException(tag + ": unknown key");

        String name = map.get("name");
        String codename = map.get("codename");
        String kernel = map.get("kernel");
        String build = map.get("build");
        String runner = map.get("runner");
        String args = map.get("args");
        String ctypeStr = map.get("ctype");
        String code = map.get("code");

        if (!name.matches("[\\x20-\\x7e]{1,40}")) throw new IOException(tag + ": bad name");
        if (!codename.matches("[A-Za-z0-9_.-]{1,32}")) throw new IOException(tag + ": bad codename");
        if (!kernel.matches("[A-Za-z0-9._+-]{1,64}")) throw new IOException(tag + ": bad kernel");
        if (!build.matches("[A-Za-z0-9._-]{1,32}")) throw new IOException(tag + ": bad build");
        if (!runner.matches("[A-Za-z0-9._-]{1,48}")) throw new IOException(tag + ": bad runner");
        if (!args.matches("[A-Za-z0-9 ._+=-]{1,200}")) throw new IOException(tag + ": bad args");
        if (!ctypeStr.matches("[0-9a-fA-F]{8,16}")) throw new IOException(tag + ": bad ctype");

        long ctype;
        try {
            ctype = Long.parseUnsignedLong(ctypeStr, 16);
        } catch (NumberFormatException e) {
            throw new IOException(tag + ": bad ctype");
        }
        if (ctype == 0) throw new IOException(tag + ": bad ctype");
        if (!code.matches("[0-9a-f]{6,16}")) throw new IOException(tag + ": bad code");

        return new Profile(id, name, codename, kernel, build, runner, args, ctype, code);
    }

    String label() {
        return name + " (" + codename + ", build " + build + ")";
    }

    boolean matches(String codename, String kernel, String build) {
        if (!this.codename.equals(codename) || !this.kernel.equals(kernel)) return false;
        return this.build.equals(build) || "eureka".equals(this.codename);
    }
}
