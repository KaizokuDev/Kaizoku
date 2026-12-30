package com.kaizo.lol;

import android.app.Activity;
import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

final class Sys {

    static final class App {
        final String name;
        final String pkg;
        final boolean system;
        Drawable icon;

        App(String name, String pkg, boolean system) {
            this.name = name;
            this.pkg = pkg;
            this.system = system;
        }
    }

    private static final Map<String, Drawable> ICONS = new ConcurrentHashMap<>();
    static final String SETTINGS = "com.android.settings";

    private Sys() {}

    static List<App> apps(Context ctx) {
        PackageManager pm = ctx.getPackageManager();
        List<App> list = new ArrayList<>();
        for (ApplicationInfo ai : pm.getInstalledApplications(0)) {
            if (ai.packageName.equals(ctx.getPackageName())) continue;
            CharSequence label = pm.getApplicationLabel(ai);
            boolean system = (ai.flags & 1) != 0;
            String name = label == null ? ai.packageName : label.toString();
            list.add(new App(name, ai.packageName, system));
        }
        Collections.sort(list, (a, b) -> a.name.compareToIgnoreCase(b.name));
        return list;
    }

    static int enableWirelessDebugging(Context ctx) {
        String key = "adb_wifi_enabled";
        try {
            ContentResolver cr = ctx.getContentResolver();
            if (Settings.Global.getInt(cr, key, 0) == 1) return 1;
            Settings.Global.putInt(ctx.getContentResolver(), key, 1);
            return Settings.Global.getInt(ctx.getContentResolver(), key, 0) == 1 ? 1 : 0;
        } catch (Exception e) {
            return -1;
        }
    }

    static Drawable iconFor(Context ctx, String pkg) {
        Drawable cached = ICONS.get(pkg);
        if (cached != null) return cached;
        try {
            Drawable d = ctx.getPackageManager().getApplicationIcon(pkg);
            if (d != null) ICONS.put(pkg, d);
            return d;
        } catch (PackageManager.NameNotFoundException e) {
            return null;
        }
    }

    static boolean installed(Context ctx, String pkg) {
        try {
            ctx.getPackageManager().getPackageInfo(pkg, 0);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    static boolean launch(Context ctx, String pkg) {
        try {
            Intent it = ctx.getPackageManager().getLaunchIntentForPackage(pkg);
            if (it == null) return false;
            it.addFlags(0x10000000);
            ctx.startActivity(it);
            return true;
        } catch (RuntimeException e) {
            Log.w("Kaizoku", "could not open " + pkg, e);
            return false;
        }
    }

    static boolean launchable(Context ctx, String pkg) {
        return ctx.getPackageManager().getLaunchIntentForPackage(pkg) != null;
    }

    static boolean openAbout(Context ctx) {
        Intent it = new Intent("android.settings.DEVICE_INFO_SETTINGS").setPackage(SETTINGS);
        return start(ctx, it);
    }

    static boolean openAppInfo(Context ctx, String pkg) {
        Uri uri = Uri.fromParts("package", pkg, null);
        Intent it = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", uri).setPackage(SETTINGS);
        return start(ctx, it);
    }

    static boolean openDeveloperSettings(Context ctx) {
        Intent it = new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS").setPackage(SETTINGS);
        return start(ctx, it);
    }

    static boolean openWirelessDebugging(Context ctx) {
        Bundle args = new Bundle();
        args.putString(":settings:fragment_args_key", "toggle_adb_wireless");

        Intent qs = new Intent("android.service.quicksettings.action.QS_TILE_PREFERENCES").setPackage(SETTINGS);
        ComponentName tile = new ComponentName(SETTINGS, "com.android.settings.development.qstile.DevelopmentTiles$WirelessDebugging");
        qs.putExtra("android.intent.extra.COMPONENT_NAME", tile);
        if (start(ctx, qs)) return true;

        Intent dash = new Intent().setClassName(SETTINGS, "com.android.settings.Settings$DevelopmentSettingsDashboardActivity");
        dash.putExtra(":settings:fragment_args_key", "toggle_adb_wireless");
        dash.putExtra(":settings:show_fragment_args", args);
        if (start(ctx, dash)) return true;

        Intent dev = new Intent("android.settings.APPLICATION_DEVELOPMENT_SETTINGS").setPackage(SETTINGS);
        dev.putExtra(":settings:fragment_args_key", "toggle_adb_wireless");
        dev.putExtra(":settings:show_fragment_args", args);
        return start(ctx, dev);
    }

    private static boolean start(Context ctx, Intent intent) {
        boolean pinned = intent.getComponent() != null
                && SETTINGS.equals(intent.getComponent().getPackageName());
        if (!pinned) {
            ResolveInfo ri = ctx.getPackageManager().resolveActivity(intent, 0);
            if (ri == null || ri.activityInfo == null) {
                Log.w("Kaizoku", "nothing answers " + intent);
                return false;
            }
            if (ri.activityInfo.name != null
                    && ri.activityInfo.name.endsWith("DevelopmentSettingsDisabledActivity")) {
                Log.w("Kaizoku", "developer options are still off");
                return false;
            }
            if (!SETTINGS.equals(ri.activityInfo.packageName)) {
                Log.w("Kaizoku", "refused: " + ri.activityInfo.packageName + " is not com.android.settings");
                return false;
            }
        }
        int flags = (ctx instanceof Activity && ((Activity) ctx).isInMultiWindowMode())
                ? 0x10009000 : 0x10008000;
        try {
            ctx.startActivity(intent.addFlags(flags));
            return true;
        } catch (RuntimeException e) {
            Log.w("Kaizoku", "could not open " + intent, e);
            return false;
        }
    }
}
