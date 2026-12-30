package com.kaizo.lol;

import android.content.Context;

import com.trinadhthatakula.wadb.WadbShellResult;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class Hider {

    static final class Status {
        boolean ok;
        boolean hideOn;
        int hidden;
        String engineSetting = "";
        String engineState = "";
        String hideList = "";
        String raw = "";

        boolean engineActive() {
            return "active".equals(engineState);
        }

        boolean engineArmed() {
            return "armed".equals(engineState);
        }
    }

    static final String[] ALWAYS_ALLOWED = {"com.kaizo.lol", "com.stripes.bypass"};
    static final String APPSAFETY = "com.oculus.appsafety";
    static final String STAGE = "/data/local/tmp/.sx7k";
    static final String HIDE_SCRIPT = "/data/local/tmp/.sx7k/sxh";
    static final String SU_BIN = "/debug_ramdisk/kumper64";
    private static final String SYNC_SCRIPT = "/data/local/tmp/.sx7k/sxt";
    private static final String HEREDOC = "KUMPER_EOF";
    private static final Pattern PKG_UID = Pattern.compile("^package:(\\S+)\\s+uid:(\\d+)");
    private static final String BRIDGE_SO = "lib" + "khid" + "er.so";

    private Hider() {}

    private static String between(String s, String a, String b) {
        if (s == null) return "";
        int i = s.indexOf(a);
        if (i < 0) return "";
        int j = s.indexOf(b, a.length() + i);
        if (j < 0) return "";
        return s.substring(i + a.length(), j);
    }

    static List<String> grantedList(Policy policy) {
        return new ArrayList<>(policy.granted());
    }

    static Status parse(String text) {
        Status st = new Status();
        st.raw = text == null ? "" : text;
        Map<String, String> map = new LinkedHashMap<>();
        for (String line : st.raw.split("\n")) {
            int eq = line.indexOf('=');
            if (eq > 0) map.put(line.substring(0, eq).trim(), line.substring(eq + 1).trim());
        }
        st.ok = map.containsKey("kumper_hide_engine_state") || map.containsKey("kumper_hide_list");
        st.engineSetting = map.containsKey("kumper_hide_engine_setting") ? map.get("kumper_hide_engine_setting") : "";
        st.engineState = map.containsKey("kumper_hide_engine_state") ? map.get("kumper_hide_engine_state") : "";
        st.hideList = map.containsKey("kumper_hide_list") ? map.get("kumper_hide_list") : "";
        st.hideOn = "enforced".equals(st.hideList);
        try {
            st.hidden = Integer.parseInt(map.getOrDefault("kumper_hide_count", "0"));
        } catch (NumberFormatException e) {
            st.hidden = 0;
        }
        return st;
    }

    static Set<String> parseHideList(String text) {
        Set<String> out = new LinkedHashSet<>();
        if (text == null) return out;
        for (String raw : text.split("\n")) {
            String line = raw.trim();
            if (line.isEmpty()) continue;
            int bar = line.indexOf('|');
            String pkg;
            if (bar >= 0) {
                String left = line.substring(0, bar).trim();
                String right = line.substring(bar + 1).trim();
                if (!right.isEmpty() && !right.equals(left)) continue;
                pkg = left;
            } else {
                if (line.indexOf(' ') > 0 || line.indexOf('\t') > 0) continue;
                pkg = line;
            }
            if (pkg.matches("[A-Za-z][A-Za-z0-9_]*(\\.[A-Za-z0-9_]+)+")) out.add(pkg);
        }
        return out;
    }

    static String reload(boolean relaunchBypass) {
        StringBuilder sb = new StringBuilder();
        sb.append("pidof kumperd >/dev/null 2>&1 || { echo KUMPER_RELOAD_OLD_RUNTIME; exit 0; }\n");
        sb.append("if [ -x /debug_ramdisk/resetprop ]; then /debug_ramdisk/resetprop -n ro.dalvik.vm.native.bridge "
                + BRIDGE_SO + " >/dev/null 2>&1; fi\n");
        sb.append("sleep 1\n");
        sb.append("old_stub=$(pidof stub_zygote 2>/dev/null)\n");
        sb.append("setprop ctl.restart zygote\n");
        sb.append("setsid sh -c 'old=\"$1\"; i=0; ok=0; hooked=0; while [ $i -lt 60 ]; do sleep 1; i=$((i+1)); now=$(pidof stub_zygote 2>/dev/null); [ -n \"$now\" ] || continue; same=0; for o in $old; do case \" $now \" in *\" $o \"*) same=1 ;; esac; done; [ $same = 0 ] || continue; n=0; bad=0; for z in zygote64 zygote; do for p in $(pidof $z 2>/dev/null); do pp=$(cut -d\" \" -f4 /proc/$p/stat 2>/dev/null); case \" $now \" in *\" $pp \"*) ;; *) continue ;; esac; n=$((n+1)); grep -q \"libkhider[.]so\" /proc/$p/maps 2>/dev/null || bad=$((bad+1)); done; done; if [ $n -ge 1 ] && [ $bad = 0 ]; then ok=$((ok+1)); else ok=0; fi; if [ $ok -ge 2 ]; then hooked=1; break; fi; done; [ \"$hooked\" = 1 ] || exit 0; true");
        sb.append("; ps -A -o pid,args 2>/dev/null | grep com[.]oculus[.]appsafety | grep -v grep | while read p rest; do kill -9 $p 2>/dev/null; done");
        if (relaunchBypass) {
            sb.append("; if pm path com.stripes.bypass >/dev/null 2>&1; then sleep 4; n=0; while [ $n -lt 30 ]; do sleep 3; n=$((n+1)); monkey -p com.stripes.bypass -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1 && break; done; fi");
        }
        sb.append("' _ \"$old_stub\" >/dev/null 2>&1 < /dev/null &\n");
        sb.append("echo KUMPER_RELOAD_REQUESTED\n");
        return rootScript(sb.toString());
    }

    static String rootScript(String script) {
        if (Adb.connected()) {
            try {
                String wrapped = "mkdir -p /data/local/tmp/.sx7k 2>/dev/null\nchmod 0700 /data/local/tmp/.sx7k 2>/dev/null\ncat > /data/local/tmp/.sx7k/sxt <<'KUMPER_EOF'\n"
                        + script + "\nKUMPER_EOF\nsu -c 'sh /data/local/tmp/.sx7k/sxt' 2>&1\n";
                WadbShellResult r = Adb.shell(wrapped, 0x9c40);
                String out = r.getStdout() == null ? "" : r.getStdout().trim();
                String err = r.getStderr() == null ? "" : r.getStderr().trim();
                String text = err.isEmpty() ? out : out + "\n" + err;
                if (r.getExitCode() != 0 || text.contains("kumper_hide_")
                        || text.contains("KUMPER_RELOAD") || text.contains("KUMPER_SYNC_DONE")) {
                    return text;
                }
            } catch (Exception e) {
            }
        }
        return Shell.run(true, script).text;
    }

    static Status status() {
        return parse(rootScript("sh /data/local/tmp/.sx7k/sxh status 2>&1"));
    }

    static String stealth() {
        return rootScript("sh /data/local/tmp/.sx7k/sxh stealth 2>&1");
    }

    static String summary(Status st, Policy policy) {
        if (!st.ok) return "Not available";
        if (!st.hideOn) return "Off";
        String engine;
        if (st.engineActive()) engine = "active";
        else if (st.engineArmed()) engine = "armed, needs app reload";
        else engine = "idle";
        return "On, " + st.hidden + " hidden, KumperHide " + engine;
    }

    static Status sync(Context ctx, Policy policy) {
        Status st = new Status();
        if (!Adb.connected() && !Shell.haveRoot()) {
            st.raw = "su: root is not active";
            return st;
        }
        boolean hideOn = policy.hideOn();
        Map<String, String> apps = thirdPartyApps();
        Set<String> allow = new LinkedHashSet<>();
        for (String a : ALWAYS_ALLOWED) allow.add(a);
        for (String g : policy.granted()) allow.add(g);

        StringBuilder head = new StringBuilder();
        head.append("M=").append(SU_BIN).append('\n');
        if (!hideOn) {
            head.append("sh ").append(HIDE_SCRIPT).append(" off >/dev/null 2>&1\n");
        } else {
            head.append("sh ").append(HIDE_SCRIPT).append(" on >/dev/null 2>&1\n");
            for (String a : allow) {
                head.append("$M --denylist rm ").append(a).append(" >/dev/null 2>&1\n");
            }
            head.append("echo ").append("KUMPER_DENY_BEGIN").append('\n');
            head.append("timeout 10 $M --denylist ls 2>/dev/null\n");
            head.append("echo ").append("KUMPER_DENY_END").append('\n');
        }
        head.append("echo KUMPER_SYNC_DONE\n");
        String denyOut = rootScript(head.toString());
        Set<String> onDeny = parseHideList(between(denyOut, "KUMPER_DENY_BEGIN", "KUMPER_DENY_END"));

        List<String> ops = new ArrayList<>();
        for (Map.Entry<String, String> e : apps.entrySet()) {
            String pkg = e.getKey();
            if (hideOn && !allow.contains(pkg) && !onDeny.contains(pkg)) {
                ops.add("$M --denylist add " + pkg + " >/dev/null 2>&1");
            }
        }

        StringBuilder sql = new StringBuilder();
        for (Map.Entry<String, String> e : apps.entrySet()) {
            String pkg = e.getKey();
            String uid = e.getValue();
            if (uid.isEmpty()) continue;
            int policyVal = allow.contains(pkg) ? 2 : 1;
            sql.append("INSERT OR REPLACE INTO policies(uid,policy,until,logging,notification) VALUES(")
                    .append(uid).append(',').append(policyVal).append(",0,1,0);\n");
        }
        for (int i = 0; i < sql.length(); ) {
            int end = Math.min(sql.length(), i + 0x898);
            if (end < sql.length()) {
                int nl = sql.lastIndexOf("\n", end);
                if (nl >= i) end = nl + 1;
            }
            String chunk = sql.substring(i, end);
            ops.add("$M --sqlite \"" + chunk + "\" >/dev/null 2>&1");
            i = end;
        }

        StringBuilder batch = new StringBuilder();
        String prefix = "M=/debug_ramdisk/kumper64\n";
        String done = "echo KUMPER_SYNC_DONE\n";
        for (String op : ops) {
            if (batch.length() > 0 && batch.length() + op.length() + 1 > 0xaf0) {
                rootScript(prefix + batch + done);
                batch.setLength(0);
            }
            batch.append(op).append('\n');
        }
        if (batch.length() > 0) {
            rootScript(prefix + batch + done);
        }
        return parse(rootScript("sh /data/local/tmp/.sx7k/sxh status 2>&1"));
    }

    static Map<String, String> thirdPartyApps() {
        Map<String, String> out = new LinkedHashMap<>();
        String text = rootScript("pm list packages -3 -U 2>/dev/null");
        for (String line : text.split("\n")) {
            Matcher m = PKG_UID.matcher(line.trim());
            if (m.find()) out.put(m.group(1), m.group(2));
        }
        return out;
    }
}
