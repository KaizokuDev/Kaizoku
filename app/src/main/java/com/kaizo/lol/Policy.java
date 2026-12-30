package com.kaizo.lol;

import android.content.Context;
import android.content.SharedPreferences;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

final class Policy {

    private static final String FILE = "groot";
    private static final String GRANTED = "granted";
    private static final String AUTO_ROOT = "auto_root";
    private static final String HIDE_ON = "hide_on";
    private static final String HISTORY = "history";
    private static final String PAIRED = "paired";
    private static final String SCRIPTS = "scripts";
    private static final String SETUP_DONE = "setup_done";
    private static final String TWEAKS_ON = "tweaks_on";
    private static final String TWEAKS_OFF = "tweaks_off";
    private static final String TWEAKS_APPLIED = "tweaks_applied";
    private static final int HISTORY_MAX = 0xc8;

    private final SharedPreferences prefs;

    Policy(Context ctx) {
        prefs = ctx.getSharedPreferences(FILE, 0);
    }

    private static long stamp(String s) {
        try {
            return Long.parseLong(s.split("\u0000", 2)[0]);
        } catch (RuntimeException e) {
            return 0;
        }
    }

    Set<String> granted() {
        return new HashSet<>(prefs.getStringSet(GRANTED, new HashSet<>()));
    }

    boolean has(String id) {
        return granted().contains(id);
    }

    void set(String id, boolean on) {
        Set<String> s = granted();
        if (on) s.add(id);
        else s.remove(id);
        prefs.edit().putStringSet(GRANTED, s).apply();
    }

    int count() {
        return granted().size();
    }

    boolean hideOn() {
        return prefs.getBoolean(HIDE_ON, true);
    }

    void hideOn(boolean on) {
        prefs.edit().putBoolean(HIDE_ON, on).apply();
    }

    boolean autoRoot() {
        return prefs.getBoolean(AUTO_ROOT, false);
    }

    void autoRoot(boolean on) {
        prefs.edit().putBoolean(AUTO_ROOT, on).apply();
    }

    int rootMode() {
        int v = prefs.getInt("root_mode", -1);
        if (v >= 0) return v;
        return autoRoot() ? 0 : 2;
    }

    void rootMode(int mode) {
        prefs.edit().putInt("root_mode", mode).apply();
        autoRoot(mode != 2);
    }

    Set<String> tweaksOn() {
        return new HashSet<>(prefs.getStringSet(TWEAKS_ON, new HashSet<>()));
    }

    Set<String> tweaksOff() {
        return new HashSet<>(prefs.getStringSet(TWEAKS_OFF, new HashSet<>()));
    }

    void setTweak(String id, boolean on) {
        Set<String> s = tweaksOn();
        if (on) s.add(id);
        else s.remove(id);
        prefs.edit().putStringSet(TWEAKS_ON, s).apply();
    }

    void setTweakOff(String id, boolean on) {
        Set<String> s = tweaksOff();
        if (on) s.add(id);
        else s.remove(id);
        prefs.edit().putStringSet(TWEAKS_OFF, s).apply();
    }

    Set<String> tweaksApplied() {
        return new HashSet<>(prefs.getStringSet(TWEAKS_APPLIED, new HashSet<>()));
    }

    void setTweakApplied(String id, boolean on) {
        Set<String> s = tweaksApplied();
        if (on) s.add(id);
        else s.remove(id);
        prefs.edit().putStringSet(TWEAKS_APPLIED, s).apply();
    }

    void note(String text) {
        String hm = new SimpleDateFormat("HH:mm", Locale.US).format(new Date());
        List<String> list = new ArrayList<>(prefs.getStringSet(HISTORY, new LinkedHashSet<>()));
        list.add(System.currentTimeMillis() + "\u0000" + hm + "\u0000" + text);
        while (list.size() > HISTORY_MAX) list.remove(0);
        prefs.edit().putStringSet(HISTORY, new LinkedHashSet<>(list)).apply();
    }

    List<String[]> history() {
        List<String> raw = new ArrayList<>(prefs.getStringSet(HISTORY, new LinkedHashSet<>()));
        raw.sort((a, b) -> Long.compare(stamp(b), stamp(a)));
        List<String[]> out = new ArrayList<>();
        for (String e : raw) {
            String[] p = e.split("\u0000", 3);
            if (p.length == 3) out.add(new String[]{p[1], p[2]});
        }
        return out;
    }

    List<String> scripts() {
        List<String> list = new ArrayList<>(prefs.getStringSet(SCRIPTS, new LinkedHashSet<>()));
        list.sort(String::compareTo);
        return list;
    }

    void addScript(String name, String body) {
        Set<String> s = new LinkedHashSet<>(prefs.getStringSet(SCRIPTS, new LinkedHashSet<>()));
        name = name.replace('|', ' ');
        body = body.replace('|', ' ');
        s.add("1|" + name + "|" + body);
        prefs.edit().putStringSet(SCRIPTS, s).apply();
    }

    void setScript(String entry, boolean on) {
        Set<String> s = new LinkedHashSet<>(prefs.getStringSet(SCRIPTS, new LinkedHashSet<>()));
        s.remove(entry);
        s.add((on ? "1" : "0") + entry.substring(1));
        prefs.edit().putStringSet(SCRIPTS, s).apply();
    }

    void removeScript(String entry) {
        Set<String> s = new LinkedHashSet<>(prefs.getStringSet(SCRIPTS, new LinkedHashSet<>()));
        s.remove(entry);
        prefs.edit().putStringSet(SCRIPTS, s).apply();
    }

    boolean paired() {
        return prefs.getBoolean(PAIRED, false);
    }

    void paired(boolean on) {
        prefs.edit().putBoolean(PAIRED, on).apply();
    }

    boolean setupDone() {
        return prefs.getBoolean(SETUP_DONE, false);
    }

    void setupDone(boolean on) {
        prefs.edit().putBoolean(SETUP_DONE, on).apply();
    }
}
