package com.kaizo.lol;

import android.util.Base64;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

final class Tweaks {

    static final class Tweak {
        final String id;
        final String label;
        final String desc;
        final String group;
        final boolean action;
        final boolean defaultOn;
        final String on;
        final String off;
        final String run;

        Tweak(String id, String label, String desc, String group, boolean action,
              boolean defaultOn, String on, String off, String run) {
            this.id = id;
            this.label = label;
            this.desc = desc;
            this.group = group;
            this.action = action;
            this.defaultOn = defaultOn;
            this.on = on;
            this.off = off;
            this.run = run;
        }
    }

    static final class Result {
        final boolean ok;
        final boolean answered;
        final String text;

        Result(boolean ok, boolean answered, String text) {
            this.ok = ok;
            this.answered = answered;
            this.text = text;
        }
    }

    static final String NO_META = "/data/local/tmp/.sx7k/nometa.sh";
    static final String RAINBOW = "/data/local/tmp/.sx7k/rainbow.sh";
    static final String WIFI_AUTO = "setprop persist.adb.tcp.port 5555";

    static final String NO_META_SCRIPT = Scripts.NO_META_SCRIPT;
    static final String RAINBOW_SCRIPT = Scripts.RAINBOW_SCRIPT;

    private static final String NOMETA_STOP = "if [ -f /data/local/tmp/.sx7k/nometa.sh ]; then sh /data/local/tmp/.sx7k/nometa.sh --stop; else pkill -9 -f '[n]ometa.sh' 2>/dev/null; rm -f /dev/.nometa_running /dev/.nometa.pid /dev/.nometa_empty.rc; for m in /system_ext/priv-app/OSUpdater/OSUpdater.apk /product/priv-app/Q4BService/Q4BService.apk /system_ext/priv-app/CompanionServer/CompanionServer.apk /system_ext/bin/telemetry /system_ext/bin/crashtelemetry /system_ext/bin/wifitelemetry /system_ext/etc/init/telemetry.rc /system_ext/etc/init/crashtelemetry.rc /system_ext/etc/init/wifitelemetry.rc /system_ext/etc/init/vendor.oculus.hardware.telemetry@1.0-service.rc; do umount \"$m\" 2>/dev/null || umount -l \"$m\" 2>/dev/null; done; settings delete global ota_update_server_url 2>/dev/null; settings delete global ota_download_url 2>/dev/null; oculuspreferences --setc app_auto_updates_enabled 1 2>/dev/null; oculuspreferences --setc update_before_shutdown_enabled 1 2>/dev/null; oculuspreferences --setc auto_up_defer_time_ms 0 2>/dev/null; for pkg in com.oculus.updater com.oculus.nux.ota com.oculus.ovrmonitormetricsservice com.oculus.devicecheckinservice com.oculus.bugreportuploader com.oculus.bugreportservice com.meta.federatedcomputing.oculus com.oculus.q4b.mdm com.oculus.q4bservice com.oculus.companion.server com.oculus.panelapp.devicepairing; do pm enable --user 0 \"$pkg\" 2>/dev/null || pm enable \"$pkg\" 2>/dev/null; done; fi; true";
    private static final String RESETPROP = "RP=/debug_ramdisk/resetprop; [ -x \"$RP\" ] || RP=/data/adb/kumper/resetprop; if [ ! -x \"$RP\" ]; then RP=/data/local/tmp/.sx7k/resetprop; mkdir -p /data/local/tmp/.sx7k 2>/dev/null; ln -sf /debug_ramdisk/kumper64 \"$RP\" 2>/dev/null || ln -sf /data/adb/kumper/kumper64 \"$RP\"; fi; \"$RP\" ro.build.type ";
    private static final String RAINBOW_STOP = "if [ -f /data/local/tmp/.sx7k/rainbow.sh ]; then sh /data/local/tmp/.sx7k/rainbow.sh --stop; else pkill -9 -f '[r]ainbow.sh' 2>/dev/null; rm -f /dev/.rainbowled_running /dev/.rainbowled.pid; rm -rf /dev/.rainbowled_orig /dev/.rainbowled_orig_* 2>/dev/null; for c in red green blue; do m=255; v=$(cat /sys/class/leds/$c/max_brightness 2>/dev/null); case \"$v\" in ''|*[!0-9]*) : ;; *) m=$v ;; esac; case \"$c\" in red) a=150 ;; green) a=0 ;; blue) a=255 ;; esac; echo none > /sys/class/leds/$c/trigger 2>/dev/null; echo $(( a * m / 255 )) > /sys/class/leds/$c/brightness 2>/dev/null; done; fi; true";
    private static final String SHOW_INDICATOR_SCRIPT = "echo LED_LS=$(ls /sys/class/leds 2>/dev/null | tr '\\n' ',')\nfor c in red green blue; do\n  d=/sys/class/leds/$c\n  if [ -d \"$d\" ]; then\n    m=$(cat \"$d/max_brightness\" 2>/dev/null)\n    case \"$m\" in ''|*[!0-9]*) m=255 ;; esac\n    case \"$c\" in red) a=150 ;; green) a=0 ;; blue) a=255 ;; esac\n    v=$(( a * m / 255 ))\n    echo none > \"$d/trigger\" 2>/dev/null\n    echo \"$v\" > \"$d/brightness\" 2>/dev/null\n    rb=$(cat \"$d/brightness\" 2>/dev/null)\n    echo \"LED_${c}=dir_ok max=$m wrote=$v now=$rb\"\n  else\n    echo \"LED_${c}=missing\"\n  fi\ndone\ntrue";
    private static final String ADB_RESTART = "\nif command -v setsid >/dev/null 2>&1; then\n  setsid sh -c 'sleep 1; stop adbd; sleep 1; start adbd' </dev/null >/dev/null 2>&1 &\nelif command -v nohup >/dev/null 2>&1; then\n  nohup sh -c 'sleep 1; stop adbd; sleep 1; start adbd' </dev/null >/dev/null 2>&1 &\nelse\n  ( sleep 1; stop adbd; sleep 1; start adbd ) </dev/null >/dev/null 2>&1 &\nfi";

    static final List<Tweak> ALL = Arrays.asList(
            new Tweak("no_meta", "No Meta", "Disables Meta metrics, bug-report and ads-ID packages and stops every telemetry daemon", "System \u00b7 Privacy", false, true, "sh /data/local/tmp/.sx7k/nometa.sh", NOMETA_STOP, null),
            new Tweak("captive_portal", "Disable Captive Portal", "Stops Quest from blocking WiFi networks without internet access, allowing auto-connection to any network", "System \u00b7 Privacy", false, true, "settings put global captive_portal_detection_enabled 0; settings put global captive_portal_mode 0", "settings put global captive_portal_detection_enabled 1; settings put global captive_portal_mode 1", null),
            new Tweak("spoof_build", "Spoof Build Type", "Spoofs build type. Userdebug can enable features such as Dogfood or ShellDebug. Some features need a restart", "System \u00b7 Care", false, true, RESETPROP + "userdebug", RESETPROP + "user", null),
            new Tweak("protect_persist", "Protect Persist", "Locks the persist partition to read-only\nBackup is stored at /sdcard", "System \u00b7 Care", false, true, "dd if=/dev/block/bootdevice/by-name/persist of=/sdcard/persist-backup.img bs=4M; blockdev --setro /dev/block/bootdevice/by-name/persist", "blockdev --setrw /dev/block/bootdevice/by-name/persist", null),
            new Tweak("cleanup", "Services Patcher Cleanup", "Removes Tiramisu's services patcher leftovers at /data/adb/tiramisu/services/", "System \u00b7 Care", true, false, null, null, "rm -rf /data/adb/tiramisu/services"),
            new Tweak("rainbow_led", "Rainbow LED", "Smoothly cycles the status LED through the full hue spectrum; turns on again each time root is taken", "System \u00b7 LED", false, false, "sh /data/local/tmp/.sx7k/rainbow.sh", RAINBOW_STOP, null),
            new Tweak("panel_scaling", "Fixed Panel Scaling", "Makes panels change size with distance", "Home \u00b7 Panels", false, true, "setprop debug.oculus.forcePanelGeometry 1", "setprop debug.oculus.forcePanelGeometry 0", null),
            new Tweak("infinite_panels", "Infinite Floating Panels", "Enables infinite floating panels", "Home \u00b7 Panels", false, true, "setprop debug.oculus.panels_limit 0", "setprop debug.oculus.panels_limit 3", null),
            new Tweak("navigator_fog", "Navigator Fog", "Enables the fog effect in the navigator background", "Home \u00b7 Panels", false, true, "setprop debug.oculus.navigator_fog 1", "setprop debug.oculus.navigator_fog 0", null),
            new Tweak("teleport", "Teleport Anywhere", "Teleport anywhere in the home environment", "Home \u00b7 Panels", false, true, "setprop debug.oculus.teleport 1", "setprop debug.oculus.teleport 0", null),
            new Tweak("ui_switching", "UI Switching", "Switches between Navigator and Dock without rebooting", "Home \u00b7 Panels", false, true, "setprop debug.oculus.navigatorUI dock", "setprop debug.oculus.navigatorUI navigator", null),
            new Tweak("home_installer", "Home Installer", "Installs the missing home environments (for devices without them, or that logged in with Private Quest). The build is matched to your OS version", "Home \u00b7 Environments", true, false, null, null, "pm list packages -d | grep -iE 'environ|quark|home' | cut -d: -f2 | xargs -r -n1 pm install-existing --user 0"),
            new Tweak("proximity", "Disable Proximity Sensor", "Prevents the headset from waking or sleeping automatically", "Input \u00b7 Sensors", false, true, "am broadcast -a com.oculus.vrpowermanager.prox_close", "am broadcast -a com.oculus.vrpowermanager.prox_open", null),
            new Tweak("guardian", "Disable Guardian", "Pauses the guardian boundary system", "Input \u00b7 Sensors", false, true, "setprop debug.oculus.guardian_pause 1", "setprop debug.oculus.guardian_pause 0", null),
            new Tweak("gamepad", "Enable Gamepad Mode", "Unlocks Xbox Gamepad option in Meta settings\nComplete the tutorial in Meta Settings before messing with whitelist in UX Patcher", "Input \u00b7 Controllers", false, true, "oculuspreferences --set multimodal_hands_and_controllers_enabled 2", "oculuspreferences --set multimodal_hands_and_controllers_enabled 0", null),
            new Tweak("multimodal", "Simultaneous Hands & Controllers", "Enables using hand tracking and controllers at the same time", "Input \u00b7 Controllers", false, true, "oculuspreferences --set multimodal_hands_and_controllers_enabled 2", "oculuspreferences --set multimodal_hands_and_controllers_enabled 0", null),
            new Tweak("controller_req", "No Controller Requirement", "Disables need for controllers when launching VR Games", "Input \u00b7 Controllers", false, true, "oculuspreferences --set controller_requirement_enabled 0", "oculuspreferences --set controller_requirement_enabled 1", null),
            new Tweak("wifi_adb", "Wireless ADB", "Enables connecting to ADB over Wi-Fi. Restarts adbd, so Kaizoku's ADB link drops for a moment. At root the port is set for the next headset restart", "Network \u00b7 ADB & USB", false, true, "setprop persist.adb.tcp.port 5555" + ADB_RESTART, "setprop persist.adb.tcp.port -1" + ADB_RESTART, null),
            new Tweak("usb_interceptor", "USB Interceptor", "Automatically enables MTP when USB is connected", "Network \u00b7 ADB & USB", false, true, "setprop persist.sys.usb.config mtp,adb", "setprop persist.sys.usb.config adb", null),
            new Tweak("kill_switch", "Internet Kill Switch", "Starts off. Blocks internet access while on; turns on again each time root is taken. At root it runs alone at the end", "Network \u00b7 Internet", false, false, "iptables -C OUTPUT -j REJECT 2>/dev/null || iptables -I OUTPUT -j REJECT", "while iptables -C OUTPUT -j REJECT 2>/dev/null; do iptables -D OUTPUT -j REJECT 2>/dev/null || break; done; true", null)
    );

    private Tweaks() {}

    static Tweak byId(String id) {
        for (Tweak t : ALL) {
            if (t.id.equals(id)) return t;
        }
        return null;
    }

    static boolean isOn(Policy policy, Tweak t) {
        if (t.action) return false;
        if (t.defaultOn) return !policy.tweaksOff().contains(t.id);
        return policy.tweaksOn().contains(t.id);
    }

    static void save(Policy policy, Tweak t, boolean on) {
        if (t.defaultOn) policy.setTweakOff(t.id, !on);
        else policy.setTweak(t.id, on);
    }

    static void showIndicator(Policy policy) {
        Result r = exec(SHOW_INDICATOR_SCRIPT);
        policy.note("LED indicator: adb=" + Adb.connected() + " haveRoot=" + Shell.haveRoot() + " " + r.text);
    }

    static Result action(String id) {
        Tweak t = byId(id);
        if (t == null || !t.action) return new Result(false, true, "Unknown bypass");
        return exec(t.run);
    }

    static Result set(String id, boolean on) {
        Tweak t = byId(id);
        if (t == null || t.action) return new Result(false, true, "Unknown bypass");
        boolean wrote = ensureScript(t);
        if (on && !wrote) return new Result(false, true, "Could not write the helper script in /data/local/tmp/.sx7k");
        Result r = exec(on ? t.on : t.off);
        if ("kill_switch".equals(id) && !r.ok) {
            Result chk = exec("iptables -C OUTPUT -j REJECT 2>/dev/null");
            if (on && chk.ok) return new Result(true, true, "Rule is in place (checked with iptables -C)");
            if (!on && chk.answered && !chk.ok) return new Result(true, true, "Rule is gone (checked with iptables -C)");
            if (on && chk.answered) return new Result(false, true, "Rule is not in place after the command");
            if (!chk.answered) return new Result(false, false, "No answer from root; the rule could not be checked");
        }
        return r;
    }

    static String applyEnabled(Policy policy) {
        Set<String> applied = policy.tweaksApplied();
        List<String> wantOn = new ArrayList<>();
        List<String> appliedIds = new ArrayList<>();
        List<String> offIds = new ArrayList<>();
        List<String> actionIds = new ArrayList<>();
        String killPiece = null;
        int missing = 0;

        for (Tweak t : ALL) {
            if (t.action) {
                wantOn.add(piece(t, "run", t.run));
                actionIds.add(t.id);
                continue;
            }
            if (isOn(policy, t)) {
                if (!ensureScript(t)) {
                    missing++;
                    continue;
                }
                if ("kill_switch".equals(t.id)) killPiece = piece(t, "on", t.on);
                else if ("wifi_adb".equals(t.id)) wantOn.add(piece(t, "on", "setprop persist.adb.tcp.port 5555"));
                else wantOn.add(piece(t, "on", t.on));
                appliedIds.add(t.id);
            } else if (applied.contains(t.id)) {
                if ("kill_switch".equals(t.id)) killPiece = piece(t, "off", t.off);
                else wantOn.add(piece(t, "off", t.off));
                offIds.add(t.id);
            }
        }

        if (wantOn.isEmpty() && killPiece == null) {
            return missing == 0 ? "" : missing + " bypass helper script could not be written";
        }

        Map<String, Boolean> results = new LinkedHashMap<>();
        StringBuilder batch = new StringBuilder();
        for (String p : wantOn) {
            if (batch.length() > 0 && batch.length() + p.length() > 0x708) {
                runBatch(batch.toString(), results);
                batch.setLength(0);
            }
            batch.append(p);
        }
        if (batch.length() > 0) runBatch(batch.toString(), results);

        if (killPiece != null) {
            runBatch(killPiece, results);
            if (!results.containsKey("kill_switch|on") && appliedIds.contains("kill_switch")) {
                Result r = exec("iptables -C OUTPUT -j REJECT 2>/dev/null");
                results.put("kill_switch|on", r.answered && r.ok);
            }
        }

        List<String> onDone = new ArrayList<>();
        List<String> offDone = new ArrayList<>();
        List<String> actionDone = new ArrayList<>();
        List<String> failed = new ArrayList<>();
        for (String id : appliedIds) {
            if (Boolean.TRUE.equals(results.get(id + "|on"))) onDone.add(id);
            else failed.add(id);
        }
        for (String id : offIds) {
            if (Boolean.TRUE.equals(results.get(id + "|off"))) offDone.add(id);
            else failed.add(id);
        }
        for (String id : actionIds) {
            if (Boolean.TRUE.equals(results.get(id + "|run"))) actionDone.add(id);
            else failed.add(id);
        }
        for (String id : onDone) policy.setTweakApplied(id, true);
        for (String id : offDone) policy.setTweakApplied(id, false);

        StringBuilder sb = new StringBuilder();
        if (!onDone.isEmpty()) {
            sb.append(onDone.size()).append(onDone.size() == 1 ? " bypass" : " bypasses").append(" on");
        }
        if (!actionDone.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(actionDone.size()).append(actionDone.size() == 1 ? " action" : " actions");
        }
        if (!offDone.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(offDone.size()).append(" off");
        }
        if (!failed.isEmpty()) {
            if (sb.length() > 0) sb.append(", ");
            sb.append(failed.size()).append(" failed: ").append(String.join(" ", failed));
        }
        if (missing > 0) {
            sb.append(" (").append(missing).append(" helper script failed)");
        }
        return sb.toString();
    }

    private static String piece(Tweak t, String phase, String body) {
        return "echo TWEAK " + t.id + " " + phase + "\n" + body + "\nK_RC=$?; echo KUMPER_RES " + t.id + " " + phase + " $K_RC\n";
    }

    private static void runBatch(String script, Map<String, Boolean> out) {
        String res = Hider.rootScript(script + "echo KUMPER_TWEAK_DONE\n");
        for (String raw : res.split("\n")) {
            String line = raw.trim();
            if (!line.startsWith("KUMPER_RES ")) continue;
            String[] p = line.split(" ");
            if (p.length != 4) continue;
            boolean ok;
            try {
                ok = Integer.parseInt(p[3]) == 0;
            } catch (NumberFormatException e) {
                ok = false;
            }
            out.put(p[1] + "|" + p[2], ok);
        }
    }

    private static Result exec(String script) {
        String res = Hider.rootScript(script + "\necho KUMPER_RC=$?\necho KUMPER_TWEAK_DONE\n");
        StringBuilder out = new StringBuilder();
        boolean answered = false;
        int rc = -1;
        for (String raw : res.split("\n")) {
            String line = raw.trim();
            if (line.startsWith("KUMPER_RC=")) {
                try {
                    rc = Integer.parseInt(line.substring("KUMPER_RC=".length()).trim());
                } catch (NumberFormatException e) {
                    rc = -1;
                }
                answered = true;
            } else if (!line.equals("KUMPER_TWEAK_DONE") && !line.isEmpty()) {
                if (out.length() > 0) out.append('\n');
                out.append(line);
            }
        }
        String text = out.toString();
        if (text.length() > 0x384) text = text.substring(0, 0x384) + "\n(cut)";
        if (!answered) {
            return new Result(false, false, text.isEmpty() ? "No answer from root" : text);
        }
        return new Result(rc == 0, true, text);
    }

    private static boolean ensureScript(Tweak t) {
        if ("no_meta".equals(t.id)) return writeScript(NO_META, NO_META_SCRIPT);
        if ("rainbow_led".equals(t.id)) return writeScript(RAINBOW, RAINBOW_SCRIPT);
        return true;
    }

    private static boolean writeScript(String path, String body) {
        byte[] raw = body.getBytes(StandardCharsets.UTF_8);
        String b64 = Base64.encodeToString(raw, Base64.NO_WRAP);
        Hider.rootScript("mkdir -p /data/local/tmp/.sx7k 2>/dev/null\nchmod 0700 /data/local/tmp/.sx7k 2>/dev/null\n: > " + path + "\necho KUMPER_TWEAK_DONE\n");
        for (int i = 0; i < b64.length(); ) {
            StringBuilder sb = new StringBuilder();
            sb.append("B=base64\n");
            sb.append("command -v base64 >/dev/null 2>&1 || B='/data/adb/kumper/busybox base64'\n");
            for (int k = 0; k < 2 && i < b64.length(); k++) {
                int end = Math.min(b64.length(), i + 0x3e8);
                sb.append("printf '%s' '").append(b64, i, end).append("' | $B -d >> ").append(path).append(" 2>/dev/null\n");
                i = end;
            }
            sb.append("echo KUMPER_TWEAK_DONE\n");
            Hider.rootScript(sb.toString());
        }
        String res = Hider.rootScript("chmod 0700 " + path + " 2>/dev/null\nwc -c < " + path + " 2>/dev/null\necho KUMPER_TWEAK_DONE\n");
        for (String line0 : res.split("\n")) {
            String line = line0.trim();
            if (line.isEmpty() || line.equals("KUMPER_TWEAK_DONE")) continue;
            try {
                return Long.parseLong(line) == raw.length;
            } catch (NumberFormatException e) {
            }
        }
        return false;
    }
}
