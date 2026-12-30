package com.kaizo.lol;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.util.Log;

public final class BootReceiver extends BroadcastReceiver {

    static final String EXTRA_AUTOROOT = "com.kaizo.lol.AUTOROOT";
    static final String EXTRA_BOOT = "com.kaizo.lol.BOOT";

    public void onReceive(Context ctx, Intent intent) {
        if (intent == null || !"android.intent.action.BOOT_COMPLETED".equals(intent.getAction())) return;
        Policy policy = new Policy(ctx);
        boolean autoRoot = policy.autoRoot() && policy.setupDone();
        Sys.enableWirelessDebugging(ctx);
        try {
            Intent open = new Intent(ctx, MainActivity.class);
            open.addFlags(0x14000000);
            open.putExtra(EXTRA_AUTOROOT, autoRoot);
            open.putExtra(EXTRA_BOOT, true);
            ctx.startActivity(open);
        } catch (RuntimeException e) {
            Log.w("Kaizoku", "could not open Kaizoku at start", e);
        }
    }
}
