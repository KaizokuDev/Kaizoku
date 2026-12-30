package com.kaizo.lol;

// Port in progress -- see MainActivity.smali (15178 lines, 213 methods) for ground truth.
// Fields, clinit, constructor, and the Tool/Tab inner classes below are verified against
// the smali. Everything else in the original class is not yet ported.
// NOTE: the smali exposes many $r8$lambda$... and -$$Nest$... synthetic bridge methods and
// MainActivity$$ExternalSyntheticLambdaN wrapper classes. These are pure javac/D8 lambda/
// nestmate desugaring artifacts with no source-level meaning -- they are reproduced
// automatically by javac from ordinary lambda expressions and private field/method access
// from nested classes, so they are intentionally NOT ported as separate methods/classes here.

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.text.Editable;
import android.text.SpannableString;
import android.text.TextWatcher;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.view.MotionEvent;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.view.View;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import lol.stripes.groot.Native;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;

public class MainActivity extends Activity {

    static final class Tool {
        final String id;
        final String label;
        final String desc;
        final int icon;

        Tool(String id, String label, String desc, int icon) {
            this.id = id;
            this.label = label;
            this.desc = desc;
            this.icon = icon;
        }
    }

    static final class Tab {
        View bar;
        boolean sel;
        ImageView icon;
        String id;
        TextView label;
        LinearLayout view;

        Tab() {
        }
    }

    private static final Tool[] TOOLS = new Tool[]{
            new Tool("files", "Files", "Browse the headset storage", 0x7f020008),
            new Tool("procs", "Processes", "See what is running", 0x7f020012),
            new Tool("logs", "Live logs", "Read the system log", 0x7f02000e),
            new Tool("device", "Device", "Memory, storage and uptime", 0x7f020007),
            new Tool("freeze", "Freeze apps", "Turn an app off without uninstalling", 0x7f02000a),
            new Tool("onroot", "On root", "Commands that run when you take root", 0x7f02000f),
            new Tool("hide", "Root hiding", "Keep root away from other apps", 0x7f02000b),
            new Tool("tweaks", "Bypasses", "All 20 Tiramisu tweaks", 0x7f020018),
            new Tool("pc", "PC connection", "Use adb from your computer", 0x7f020010),
            new Tool("history", "Root history", "What Kaizoku did and allowed", 0x7f02000c),
            new Tool("power", "Restart", "Restart, recovery or bootloader", 0x7f020011),
    };

    private LinearLayout appList;
    private List<Sys.App> apps = new ArrayList<>();
    private TextView appsCount;
    private final Runnable appsReload = this::loadApps;
    private boolean autoRootPending;
    private boolean bootAsk;
    private boolean bootPromptShown;
    private boolean connBusy;
    private boolean connWatchOn;
    private FrameLayout content;
    private boolean hideChecking;
    private boolean hideEngineActive;
    private boolean hideEngineArmed;
    private String hideRaw = "";
    private String hideState = "Checking\u2026";
    private final ExecutorService icons = Executors.newFixedThreadPool(2, (ThreadFactory) MainActivity::newThread);
    private boolean inSetup;
    private final ExecutorService io = Executors.newSingleThreadExecutor();
    private boolean mainStarted;
    private LinearLayout nav;
    private TextView notice;
    private Runnable noticeHide;
    private FrameLayout root;
    private boolean onlySuperuser;
    private String page = "home";
    private boolean pairBusy;
    private String pairCode = "";
    private boolean pairDone;
    private boolean pairManual;
    private String pairNote = "";
    private Runnable pairPaint;
    private TextView pairPortLine;
    private String pairPortText = "";
    private String pairSearchError = "";
    private boolean pairWatchOn;
    private Policy policy;
    private boolean rootBusy;
    private String rootHeadline = "";
    private final StringBuilder rootLog = new StringBuilder();
    private ScrollView rootLogScroll;
    private TextView rootLogView;
    private String rootState = "Checking\u2026";
    private boolean rooted;
    private String search = "";
    private int setupAt = -1;
    private boolean shellRoot;
    private ImageView soundIcon;
    Ui.Switch kzSw;
    TextView kzCrumb;
    TextView kzTag;
    private TextView soundLabel;
    private boolean sounds = true;
    private final List<Tab> tabs = new ArrayList<>();
    private int termAt;
    private final List<String> termHistory = new ArrayList<>();
    private final StringBuilder termOut = new StringBuilder();
    private ScrollView termScroll;
    private TextView termView;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private BroadcastReceiver watcher;

    private static Thread newThread(Runnable r) {
        Thread t = new Thread(r, "groot-icons");
        t.setDaemon(true);
        return t;
    }

    private void addRule(LinearLayout parent) {
        View rule = Ui.rule(this);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, Ui.dp(this, 1.0f));
        lp.leftMargin = Ui.dp(this, 10.0f);
        lp.rightMargin = Ui.dp(this, 10.0f);
        parent.addView(rule, lp);
    }

    private void addTab(String id, String label, int iconRes) {
        Tab tab = new Tab();
        tab.id = id;
        LinearLayout row = Ui.rowBox(this);
        row.setGravity(0x11);
        row.setMinimumHeight(Ui.dp(this, 40.0f));
        int pad = Ui.dp(this, 14.0f);
        row.setPadding(pad, 0, pad, 0);
        tab.icon = Ui.icon(this, iconRes, 0x14, Ui.MUTED);
        row.addView(tab.icon);
        tab.label = Ui.text(this, label, 0xb, Ui.TEXT);
        tab.label.setVisibility(0x8);
        tab.label.setMaxLines(1);
        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(-2, -2);
        root.addView(tab.label, flp);
        row.setOnClickListener(v -> {
            click(v);
            show(id);
        });
        row.setClickable(true);
        row.setOnHoverListener(new Kz.Hover(this, tabs.size()));
        tab.view = row;
        tabs.add(tab);
        LinearLayout.LayoutParams navLp = new LinearLayout.LayoutParams(-2, -2);
        nav.addView(row, navLp);
        paintTab(tab, false);
    }

    private void addTop(LinearLayout parent, View child, int topDp) {
        LinearLayout.LayoutParams lp = wide();
        lp.topMargin = Ui.dp(this, (float) topDp);
        parent.addView(child, lp);
    }

    private void appendRootLog(String line) {
        rootLog.append(line).append('\n');
        if (rootLogView != null) {
            rootLogView.setText(rootLog.toString());
        }
        if (rootLogScroll != null) {
            rootLogScroll.post(() -> rootLogScroll.fullScroll(0x82));
        }
    }

    private View appsPage() {
        LinearLayout page = pageBox();
        page.addView(pageHead("Apps", "Choose which apps may use superuser. New installs show up by themselves."), wide());

        LinearLayout searchRow = Ui.rowBox(this);
        searchRow.setPadding(0, Ui.dp(this, 16.0f), 0, Ui.dp(this, 10.0f));

        LinearLayout searchBox = Ui.rowBox(this);
        searchBox.setBackground(Ui.box(Ui.SURFACE, Ui.LINE2, Ui.dp(this, 10.0f)));
        int d12 = Ui.dp(this, 12.0f);
        int d2 = Ui.dp(this, 2.0f);
        int d8 = Ui.dp(this, 8.0f);
        searchBox.setPadding(d12, d2, d8, d2);
        searchBox.addView(Ui.icon(this, 0x7f020013, 0x14, Ui.FAINT));

        EditText searchField = Ui.field(this, "Search apps");
        searchField.setBackground(null);
        int d10 = Ui.dp(this, 10.0f);
        searchField.setPadding(d10, d10, 0, d10);
        searchField.setOnFocusChangeListener((v, focused) ->
                searchBox.setBackground(Ui.box(Ui.SURFACE, focused ? Ui.LEAF : Ui.LINE2, Ui.dp(this, 10.0f), focused ? Ui.dp(this, 2.0f) : 0)));
        searchField.setText(search);
        searchField.setSelection(search.length());
        searchField.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable s) {
                search = s.toString();
                fillAppList();
            }
        });
        searchBox.addView(searchField, new LinearLayout.LayoutParams(0, -2, 1.0f));
        searchRow.addView(searchBox, new LinearLayout.LayoutParams(0, -2, 1.0f));

        Button allBtn = Ui.button(this, "All");
        Button suBtn = Ui.button(this, "Superuser");
        Ui.pill(this, allBtn, !onlySuperuser);
        Ui.pill(this, suBtn, onlySuperuser);
        allBtn.setOnClickListener(v -> {
            click(v);
            onlySuperuser = false;
            show("apps");
        });
        suBtn.setOnClickListener(v -> {
            click(v);
            onlySuperuser = true;
            show("apps");
        });
        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(-2, -2);
        btnLp.leftMargin = d8;
        searchRow.addView(allBtn, btnLp);
        searchRow.addView(suBtn, btnLp);
        page.addView(searchRow, wide());

        appsCount = Ui.text(this, "", 0xd, Ui.MUTED);
        appsCount.setPadding(d2, 0, 0, d8);
        page.addView(appsCount, wide());

        appList = Ui.card(this);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(appList);
        page.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));

        fillAppList();
        return page;
    }

    private void checkRoot(boolean wantAutoRoot) {
        io.execute(() -> checkRootBg(wantAutoRoot));
    }

    private void checkRootBg(boolean wantAutoRoot) {
        boolean haveRoot = Shell.haveRoot();
        List<String> ran = new ArrayList<>();
        if (haveRoot && wantAutoRoot) {
            for (String entry : policy.scripts()) {
                String[] parts = entry.split("\\|", 3);
                if (parts.length == 3 && parts[0].equals("1")) {
                    Shell.run(true, parts[2]);
                    ran.add(parts[1]);
                }
            }
        }
        ui.post(() -> checkRootUi(haveRoot, wantAutoRoot, ran));
    }

    private void checkRootUi(boolean haveRoot, boolean wantAutoRoot, List<String> ran) {
        boolean was = rooted;
        rooted = haveRoot;
        if (haveRoot && !was) {
            shellRoot = true;
        }
        if (wantAutoRoot && haveRoot) {
            policy.note("Kaizoku took root");
            if (!ran.isEmpty()) {
                toast("Ran " + ran.size() + (ran.size() == 1 ? " script" : " scripts"));
            }
        }
        if (haveRoot) {
            refreshRootStatus();
        } else if (wantAutoRoot) {
            startRootFlow();
            return;
        }
        if (inSetup) {
            return;
        }
        if (!page.equals("home")) {
            return;
        }
        if (wantAutoRoot || was != haveRoot) {
            show("home");
        }
    }

    private void click(View v) {
        if (sounds) {
            v.playSoundEffect(0);
        }
    }

    private Button developerButton() {
        Button b = Ui.button(this, "Developer settings");
        b.setOnClickListener(v -> {
            click(v);
            if (!Sys.openDeveloperSettings(this)) {
                toast("Developer settings would not open. Open Settings, System, Developer options.");
            }
        });
        return b;
    }

    private LinearLayout.LayoutParams gap() {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        lp.leftMargin = Ui.dp(this, 10.0f);
        return lp;
    }

    private void grantStartPermissions() {
        String pkg = getPackageName();
        if (Adb.connected()) {
            try {
                Adb.shell("appops set " + pkg + " SYSTEM_ALERT_WINDOW allow; pm grant " + pkg + " android.permission.WRITE_SECURE_SETTINGS", 0x2710);
            } catch (Exception ignored) {
            }
        }
        if (Shell.haveRoot()) {
            Shell.run(true, "appops set " + pkg + " SYSTEM_ALERT_WINDOW allow");
            Shell.run(true, "pm grant " + pkg + " android.permission.WRITE_SECURE_SETTINGS");
        }
    }

    private TextView help(String s) {
        TextView t = Ui.text(this, s, 0xe, Ui.MUTED);
        t.setLineSpacing(0.0f, 1.2f);
        return t;
    }

    private LinearLayout pageBox() {
        LinearLayout box = Ui.column(this);
        int side = Ui.dp(this, 30.0f);
        int top = Ui.dp(this, 14.0f);
        int bottom = Ui.dp(this, 112.0f);
        int screenWidth = getResources().getDisplayMetrics().widthPixels;
        int maxWidth = Ui.dp(this, 700.0f);
        int extra = Math.max(screenWidth - maxWidth, 0);
        box.setPadding(side, top, extra + side, bottom);
        return box;
    }

    private LinearLayout pageHead(String title, String subtitle) {
        LinearLayout box = Ui.column(this);
        box.addView(Ui.title(this, title), wide());
        if (subtitle != null && !subtitle.isEmpty()) {
            TextView sub = Ui.subtitle(this, subtitle);
            sub.setPadding(0, Ui.dp(this, 3.0f), 0, 0);
            box.addView(sub, wide());
        }
        return box;
    }

    private LinearLayout.LayoutParams wide() {
        return new LinearLayout.LayoutParams(-1, -2);
    }

    private static String parent(String path) {
        if (path.endsWith("/")) {
            path = path.substring(0, path.length() - 1);
        }
        int idx = path.lastIndexOf('/');
        if (idx > 0) {
            return path.substring(0, idx + 1);
        }
        return "/";
    }

    private static String quote(String s) {
        return "'" + s.replace("'", "'\\''") + "'";
    }

    private void refreshRootStatus() {
        if (hideChecking) {
            return;
        }
        hideChecking = true;
        io.execute(this::refreshRootStatusBg);
    }

    private void refreshRootStatusBg() {
        Shell.Out idOut = Shell.run(true, "id -u 2>/dev/null");
        Hider.Status status = Hider.status();
        ui.post(() -> refreshRootStatusUi(idOut, status));
    }

    private void refreshRootStatusUi(Shell.Out idOut, Hider.Status status) {
        hideChecking = false;
        String id = idOut.text.trim();
        if (idOut.ok() && "0".equals(id)) {
            rootState = "Running";
            Tweaks.showIndicator(policy);
        } else {
            rootState = "Not running";
        }
        hideRaw = status.raw;
        hideEngineActive = status.engineActive();
        hideEngineArmed = status.engineArmed();
        hideState = Hider.summary(status, policy);
        if (inSetup) {
            return;
        }
        if (page.equals("home")) {
            show("home");
        } else if (page.equals("tool:hide")) {
            show("tool:hide");
        }
    }

    private void retryPairWatch() {
        if (inSetup && setupAt == 2 && pairPortLine != null && !pairDone && !Adb.connected() && !pairWatchOn) {
            pairSearchError = "";
            pairWatchOn = true;
            Adb.startPairingWatch();
            paintPairLine();
        }
    }

    private void show(String page) {
        this.page = page;
        kzSync(page);
        inSetup = false;
        if (pairWatchOn) {
            pairWatchOn = false;
            Adb.stopPairingWatch();
        }
        for (Tab tab : tabs) {
            boolean sel = tab.id.equals(page) || (page.startsWith("tool:") && kzFallback(page, tab.id));
            paintTab(tab, sel);
        }
        content.removeAllViews();
        View v;
        if (page.equals("home")) {
            v = homePage();
        } else if (page.equals("apps")) {
            v = appsPage();
        } else if (page.equals("term")) {
            v = termPage();
        } else if (page.equals("tools")) {
            v = toolsPage();
        } else if (page.startsWith("tool:")) {
            v = toolPage(page.substring(5));
        } else {
            v = homePage();
        }
        content.addView(v, new FrameLayout.LayoutParams(-1, -1));
        v.setAlpha(0.0f);
        v.animate().alpha(1.0f).setDuration(0x8c).setInterpolator(new DecelerateInterpolator()).start();
    }

    private void toast(String msg) {
        if (notice == null) {
            TextView t = Ui.text(this, "", 0xd, Ui.TEXT);
            t.setMaxLines(3);
            t.setBackground(Ui.box(Ui.APP, 0, Ui.dp(this, 16.0f)));
            int pad = Ui.dp(this, 16.0f);
            int padV = Ui.dp(this, 10.0f);
            t.setPadding(pad, padV, pad, padV);
            t.setAlpha(0.0f);
            FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(-2, -2, 0x31);
            lp.topMargin = Ui.dp(this, 28.0f);
            root.addView(t, lp);
            notice = t;
        }
        notice.setText(msg);
        if (noticeHide != null) {
            notice.removeCallbacks(noticeHide);
        }
        notice.setTranslationY(-(float) Ui.dp(this, 40.0f));
        notice.setAlpha(0.0f);
        notice.animate().translationY(0.0f).alpha(1.0f).setDuration(0xb4).setInterpolator(new DecelerateInterpolator()).start();
        noticeHide = new Kz.HideNotice(notice);
        notice.postDelayed(noticeHide, 0x898);
    }

    private void askWirelessAtBoot() {
        if (!bootAsk || bootPromptShown) {
            return;
        }
        if (!policy.setupDone() || rooted) {
            bootPromptShown = true;
            return;
        }
        if (Adb.connected()) {
            return;
        }
        int adbWifi;
        try {
            adbWifi = Settings.Global.getInt(getContentResolver(), "adb_wifi_enabled", 0);
        } catch (Exception e) {
            adbWifi = 0;
        }
        if (adbWifi == 1) {
            return;
        }
        boolean havePerm = checkSelfPermission("android.permission.WRITE_SECURE_SETTINGS") == 0;
        if (havePerm && Sys.enableWirelessDebugging(this) >= 0) {
            bootPromptShown = true;
            return;
        }
        bootPromptShown = true;
        Ui.confirm(this, "Turn on Wireless debugging",
                "Kaizoku opened at headset start. Turn on Wireless debugging so Kaizoku can connect and take root.",
                "Open Wireless debugging", "Later",
                new Kz.RunClick((dialog, which) -> {
                    if (!Sys.openWirelessDebugging(this)) {
                        toast("That page would not open. Settings, Developer options, Wireless debugging.");
                    }
                }));
    }

    private View brandHeader() {
        LinearLayout row = Ui.rowBox(this);
        row.setPadding(Ui.dp(this, 4.0f), Ui.dp(this, 2.0f), Ui.dp(this, 6.0f), Ui.dp(this, 6.0f));
        row.addView(logoMark(0x2a));
        LinearLayout col = Ui.column(this);
        LinearLayout.LayoutParams colLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        colLp.leftMargin = Ui.dp(this, 10.0f);
        TextView title = Ui.text(this, "Kaizoku", 0x13, Ui.TEXT);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        col.addView(title);
        col.addView(Ui.text(this, "Quest root manager", 0xb, Ui.MUTED));
        row.addView(col, colLp);
        return row;
    }

    private void deviceTool(LinearLayout parent) {
        LinearLayout panel = Ui.codePanel(this);
        TextView label = Ui.mono(this, "Reading\u2026", 0xc, Ui.CODE_TEXT);
        panel.addView(label, wide());
        parent.addView(panel, wide());
        io.execute(() -> deviceToolBg(label));
    }

    private void deviceToolBg(TextView label) {
        Shell.Out mem = Shell.run(false, "cat /proc/meminfo | head -3");
        Shell.Out disk = Shell.run(false, "df -h /data | tail -1");
        Shell.Out uptime = Shell.run(false, "uptime");
        Shell.Out model = Shell.run(false, "getprop ro.product.model");
        String text = "Model     " + model.text.trim() + "\nAndroid   " + Build.VERSION.RELEASE
                + "\n\n" + mem.text + "\n" + disk.text + "\n" + uptime.text;
        ui.post(() -> label.setText(text));
    }

    private void filesTool(LinearLayout parent, String path) {
        parent.removeAllViews();
        LinearLayout head = Ui.rowBox(this);
        head.setPadding(Ui.dp(this, 2.0f), 0, 0, Ui.dp(this, 10.0f));
        head.addView(Ui.icon(this, 0x7f020009, 0x12, Ui.LEAF));
        TextView pathText = Ui.mono(this, path, 0xd, Ui.MUTED);
        LinearLayout.LayoutParams pathLp = new LinearLayout.LayoutParams(-2, -2);
        pathLp.leftMargin = Ui.dp(this, 8.0f);
        head.addView(pathText, pathLp);
        parent.addView(head, wide());

        LinearLayout card = Ui.card(this);
        parent.addView(card, wide());
        TextView loading = Ui.text(this, "Reading\u2026", 0xe, Ui.MUTED);
        int d14 = Ui.dp(this, 14.0f);
        int d18 = Ui.dp(this, 18.0f);
        loading.setPadding(d14, d18, d14, d18);
        card.addView(loading, wide());

        boolean wasRooted = rooted;
        io.execute(() -> filesToolBg(wasRooted, path, card, parent));
    }

    private void filesToolBg(boolean wasRooted, String path, LinearLayout card, LinearLayout parent) {
        Shell.Out out = Shell.run(wasRooted, "ls -1Ap " + quote(path));
        ui.post(() -> filesToolUi(card, out, path, parent));
    }

    private void filesToolUi(LinearLayout card, Shell.Out out, String path, LinearLayout parent) {
        card.removeAllViews();
        if (!out.ok()) {
            String msg;
            if (out.text.contains("Permission denied")) {
                msg = rooted ? "Kaizoku may not read that folder." : "Take root on the Home screen to read this one.";
            } else {
                msg = "Could not read that folder.";
            }
            TextView t = Ui.text(this, msg, 0xe, Ui.MUTED);
            int d14 = Ui.dp(this, 14.0f);
            int d18 = Ui.dp(this, 18.0f);
            t.setPadding(d14, d18, d14, d18);
            card.addView(t, wide());
            return;
        }
        int count = 0;
        if (!path.equals("/")) {
            LinearLayout up = Ui.iconRow(this, 0x7f020009, "..", "Up one folder", null);
            up.setOnClickListener(v -> {
                click(v);
                filesTool(parent, parent(path));
            });
            Ui.ripple(up);
            card.addView(up, wide());
            count = 1;
        }
        for (String rawLine : out.text.split("\n")) {
            String line = rawLine.trim();
            if (line.isEmpty()) {
                continue;
            }
            boolean isDir = line.endsWith("/");
            if (count > 0) {
                addRule(card);
            }
            int iconRes = isDir ? 0x7f020009 : 0x7f020008;
            String display = isDir ? line.substring(0, line.length() - 1) : line;
            LinearLayout row = Ui.iconRow(this, iconRes, display, null, null);
            if (isDir) {
                String fullEntry = line;
                row.setOnClickListener(v -> {
                    click(v);
                    filesTool(parent, path + fullEntry);
                });
                Ui.ripple(row);
            }
            card.addView(row, wide());
            count++;
        }
        if (count == 0) {
            TextView t = Ui.text(this, "This folder is empty.", 0xe, Ui.MUTED);
            int d14 = Ui.dp(this, 14.0f);
            int d18 = Ui.dp(this, 18.0f);
            t.setPadding(d14, d18, d14, d18);
            card.addView(t, wide());
        }
    }

    private void fillAppList() {
        if (appList == null) {
            return;
        }
        appList.removeAllViews();
        String q = search.trim().toLowerCase(Locale.US);
        List<Sys.App> filtered = new ArrayList<>();
        for (Sys.App app : apps) {
            boolean has = policy.has(app.pkg);
            if (onlySuperuser && !has) {
                continue;
            }
            if (!q.isEmpty() && !app.name.toLowerCase(Locale.US).contains(q) && !app.pkg.toLowerCase(Locale.US).contains(q)) {
                continue;
            }
            filtered.add(app);
        }
        if (appsCount != null) {
            if (apps.isEmpty()) {
                appsCount.setText("");
            } else {
                int withSu = 0;
                for (Sys.App app : filtered) {
                    if (policy.has(app.pkg)) {
                        withSu++;
                    }
                }
                appsCount.setText(filtered.size() + (filtered.size() == 1 ? " app" : " apps") + " \u00b7 " + withSu + " with superuser");
            }
        }
        if (filtered.isEmpty()) {
            String msg;
            if (apps.isEmpty()) {
                msg = "Reading the app list\u2026";
            } else if (q.isEmpty()) {
                msg = "No app has superuser yet.";
            } else {
                msg = "No app matches that.";
            }
            TextView t = Ui.text(this, msg, 0xe, Ui.MUTED);
            int d14 = Ui.dp(this, 14.0f);
            int d22 = Ui.dp(this, 22.0f);
            t.setPadding(d14, d22, d14, d22);
            appList.addView(t, wide());
            return;
        }
        for (int i = 0; i < filtered.size(); i++) {
            Sys.App app = filtered.get(i);
            boolean has = policy.has(app.pkg);
            Ui.Switch sw = new Ui.Switch(this, has);
            LinearLayout row = Ui.listRow(this, null, app.name, app.pkg, sw);
            ImageView iv = new ImageView(this);
            LinearLayout.LayoutParams ivLp = new LinearLayout.LayoutParams(Ui.dp(this, 36.0f), Ui.dp(this, 36.0f));
            ivLp.rightMargin = Ui.dp(this, 13.0f);
            iv.setImageDrawable(app.icon);
            row.addView(iv, 0, ivLp);
            if (app.icon == null && !icons.isShutdown()) {
                Context appCtx = getApplicationContext();
                icons.execute(() -> fillAppListIcon(appCtx, app, iv));
            }
            View.OnClickListener toggle = v -> fillAppListToggle(app, sw, v);
            row.setOnClickListener(toggle);
            sw.setOnClickListener(toggle);
            Ui.ripple(row);
            appList.addView(row, wide());
            if (i < filtered.size() - 1) {
                addRule(appList);
            }
        }
    }

    private void fillAppListIcon(Context ctx, Sys.App app, ImageView iv) {
        Drawable icon = Sys.iconFor(ctx, app.pkg);
        if (icon != null) {
            ui.post(() -> {
                app.icon = icon;
                iv.setImageDrawable(icon);
            });
        }
    }

    private void fillAppListToggle(Sys.App app, Ui.Switch sw, View v) {
        click(v);
        boolean newState = !policy.has(app.pkg);
        policy.set(app.pkg, newState);
        sw.setOn(newState);
        policy.note((newState ? "Gave superuser to " : "Took superuser from ") + app.name);
        toast(app.name + (newState ? " was given superuser" : " lost superuser"));
        if (onlySuperuser && !newState) {
            fillAppList();
        }
        if (rooted) {
            io.execute(this::fillAppListSync);
        }
    }

    private void fillAppListSync() {
        Hider.sync(this, policy);
        ui.post(this::refreshRootStatus);
    }

    private void freezeTool(LinearLayout parent) {
        TextView help = Ui.text(this, rooted ? "A frozen app stays installed but cannot run." : "Take root on the Home screen first.", 0xd, Ui.MUTED);
        help.setPadding(Ui.dp(this, 2.0f), 0, 0, Ui.dp(this, 10.0f));
        parent.addView(help, wide());

        LinearLayout card = Ui.card(this);
        parent.addView(card, wide());

        int count = 0;
        for (Sys.App app : apps) {
            if (app.system) {
                continue;
            }
            if (count > 0) {
                addRule(card);
            }
            Button btn = Ui.button(this, "Freeze");
            LinearLayout row = Ui.listRow(this, app.icon, app.name, app.pkg, btn);
            row.setOnClickListener(v -> btn.performClick());
            btn.setOnClickListener(v -> freezeToolClick(btn, app, v));
            card.addView(row, wide());
            count++;
        }
        if (count == 0) {
            TextView t = Ui.text(this, "No third-party apps yet.", 0xe, Ui.MUTED);
            int d14 = Ui.dp(this, 14.0f);
            int d18 = Ui.dp(this, 18.0f);
            t.setPadding(d14, d18, d14, d18);
            card.addView(t, wide());
        }
    }

    private void freezeToolClick(Button btn, Sys.App app, View v) {
        click(v);
        if (!rooted) {
            toast("Take root first");
            return;
        }
        btn.setEnabled(false);
        io.execute(() -> freezeToolBg(app, btn));
    }

    private void freezeToolBg(Sys.App app, Button btn) {
        Shell.Out out = Shell.run(true, "pm disable-user --user 0 " + app.pkg);
        ui.post(() -> freezeToolDone(btn, out, app));
    }

    private void freezeToolDone(Button btn, Shell.Out out, Sys.App app) {
        btn.setEnabled(true);
        toast(out.ok() ? (app.name + " frozen") : ("Could not freeze " + app.name));
        policy.note((out.ok() ? "Froze " : "Failed to freeze ") + app.name);
    }

    private void hideTool(LinearLayout parent) {
        parent.removeAllViews();
        if (!rooted) {
            TextView t = Ui.text(this, "Take root on the Home screen first. Root hiding uses Kaizoku's built-in KumperHide engine and hide list, so it needs root.", 0xd, Ui.MUTED);
            t.setPadding(Ui.dp(this, 2.0f), 0, 0, Ui.dp(this, 10.0f));
            parent.addView(t, wide());
        }

        Ui.Switch sw = new Ui.Switch(this, policy.hideOn());
        LinearLayout switchRow = Ui.listRow(this, null, "Hide root from apps", "Apps without superuser go on the hide list", sw);
        sw.setOnClickListener(v -> hideToolToggle(sw, v));
        switchRow.setOnClickListener(v -> sw.performClick());
        Ui.ripple(switchRow);
        LinearLayout switchCard = Ui.card(this);
        switchCard.addView(switchRow, wide());
        parent.addView(switchCard, wide());

        LinearLayout statusCard = Ui.card(this);
        if (rooted) {
            boolean on = hideState.startsWith("On");
            statusCard.addView(statusRow("Root hiding", hideState, on ? Ui.LEAF : Ui.MUTED), wide());
            addRule(statusCard);
            String engineText = hideEngineActive ? "Active" : (hideEngineArmed ? "Armed, needs app reload" : "Not active");
            statusCard.addView(statusRow("KumperHide", engineText, hideEngineActive ? Ui.LEAF : Ui.MUTED), wide());
            addRule(statusCard);
            String listText = on ? "Enforced" : "Off";
            statusCard.addView(statusRow("Hide list", listText, on ? Ui.LEAF : Ui.MUTED), wide());
        } else {
            boolean on = policy.hideOn();
            String text = on ? "On with root" : "Off";
            statusCard.addView(statusRow("Root hiding", text, on ? Ui.LEAF : Ui.MUTED), wide());
        }
        addTop(parent, statusCard, 0xc);

        TextView help = Ui.text(this, "An app with superuser is taken off the hide list and its root calls are allowed. An app without superuser is hidden from root and its root calls are refused. Kaizoku itself and Stripes Bypass always keep superuser. Meta App Safety is hidden too, so games that ask it (Gilla, Animal Company and others) see no root. Kaizoku runs on the stock kernel: it does not change the kernel or the boot partition.", 0xd, Ui.MUTED);
        help.setLineSpacing(0.0f, 1.15f);
        addTop(parent, help, 0xe);

        if (rooted) {
            LinearLayout row = Ui.rowBox(this);
            row.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
            Button applyBtn = Ui.button(this, "Apply now");
            applyBtn.setOnClickListener(v -> hideToolApplyClick(applyBtn, v));
            row.addView(applyBtn);
            if (!hideEngineActive) {
                Button reloadBtn = Ui.button(this, "Reload apps to turn KumperHide on");
                reloadBtn.setOnClickListener(v -> hideToolReloadClick(v));
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
                lp.leftMargin = Ui.dp(this, 8.0f);
                row.addView(reloadBtn, lp);
            }
            parent.addView(row, wide());

            if (!hideRaw.isEmpty()) {
                LinearLayout panel = Ui.codePanel(this);
                TextView raw = Ui.mono(this, hideRaw, 0xb, Ui.CODE_TEXT);
                raw.setTextIsSelectable(true);
                panel.addView(raw, wide());
                addTop(parent, panel, 0xd);
            }
        }
    }

    private void hideToolToggle(Ui.Switch sw, View v) {
        click(v);
        boolean on = !sw.isOn();
        sw.setOn(on);
        policy.hideOn(on);
        if (rooted) {
            toast(on ? "Root hiding is on" : "Root hiding is off");
            io.execute(this::hideToolSync);
        } else {
            toast(on ? "Saved. It turns on with root." : "Saved");
        }
    }

    private void hideToolSync() {
        Hider.sync(this, policy);
        ui.post(this::refreshRootStatus);
    }

    private void hideToolApplyClick(Button btn, View v) {
        click(v);
        btn.setEnabled(false);
        io.execute(() -> hideToolApplyBg(btn));
    }

    private void hideToolApplyBg(Button btn) {
        Hider.sync(this, policy);
        ui.post(() -> hideToolApplyDone(btn));
    }

    private void hideToolApplyDone(Button btn) {
        btn.setEnabled(true);
        refreshRootStatus();
        toast("Root hiding is up to date");
    }

    private void hideToolReloadClick(View v) {
        click(v);
        Ui.confirm(this, "Restart the apps and VR shell?",
                "This restarts the headset's app framework: all apps and the VR shell close and reopen, about 30 seconds. Root stays on and KumperHide turns on.",
                "Restart apps", "No",
                new Kz.RunClick((dialog, which) -> {
                    policy.note("Restarted the apps to turn KumperHide on");
                    io.execute(this::hideToolReloadBg);
                }));
    }

    private void hideToolReloadBg() {
        if (policy.hideOn()) {
            Hider.stealth();
        }
        Hider.reload(false);
    }

    private void historyTool(LinearLayout parent) {
        List<String[]> history = policy.history();
        if (history.isEmpty()) {
            TextView t = Ui.text(this, "Nothing yet. Root actions and app changes show up here.", 0xd, Ui.MUTED);
            t.setPadding(Ui.dp(this, 2.0f), 0, 0, 0);
            parent.addView(t, wide());
            return;
        }
        LinearLayout card = Ui.card(this);
        parent.addView(card, wide());
        for (int i = 0; i < history.size(); i++) {
            String[] entry = history.get(i);
            if (i > 0) {
                addRule(card);
            }
            LinearLayout row = Ui.iconRow(this, 0x7f02000c, entry[1], entry[0], null);
            card.addView(row, wide());
        }
    }

    private View homePage() {
        LinearLayout box = pageBox();
        kzAdd(box, Ui.title(this, "home"), 4, 0x10);
        kzAdd(box, kzHero(), 0, 0x10);
        kzAdd(box, kzModeRow(), 0, 0x12);
        kzAdd(box, kzStatus(), 0, 0x10);
        kzAdd(box, kzFooter(), 0, 0);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(box);
        return scroll;
    }

    private void kzSync(String page) {
        if (kzCrumb != null) {
            String tag = page.startsWith("tool:") ? page.substring(5) : page;
            if (tag.equals("term")) {
                tag = "shell";
            }
            if (tag.equals("hide")) {
                tag = "hiding";
            }
            kzCrumb.setText("kaizoku / ".concat(tag));
        }
        if (kzTag != null) {
            kzTag.setText(rooted ? "quest \u00b7 root on" : "quest \u00b7 root off");
        }
    }

    private View kzTopline() {
        LinearLayout row = Ui.rowBox(this);
        row.setPadding(Ui.dp(this, 30.0f), Ui.dp(this, 20.0f), Ui.dp(this, 30.0f), 0);
        kzCrumb = Ui.text(this, "kaizoku / home", 0xc, Ui.FAINT);
        row.addView(kzCrumb, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return row;
    }

    private void kzAdd(LinearLayout parent, View child, int topDp, int bottomDp) {
        LinearLayout.LayoutParams lp = wide();
        lp.topMargin = Ui.dp(this, (float) topDp);
        lp.bottomMargin = Ui.dp(this, (float) bottomDp);
        parent.addView(child, lp);
    }

    private View kzHero() {
        LinearLayout row = Ui.rowBox(this);
        ImageView logo = new ImageView(this);
        logo.setImageResource(0x7f02001b);
        int logoSize = Ui.dp(this, 46.0f);
        LinearLayout.LayoutParams logoLp = new LinearLayout.LayoutParams(logoSize, logoSize);
        logoLp.rightMargin = Ui.dp(this, 16.0f);
        row.addView(logo, logoLp);

        LinearLayout col = Ui.column(this);
        TextView title = Ui.text(this, "kaizoku", 0x11, Ui.TEXT);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        col.addView(title);

        String desc = "Kaizo (Japanese: \u6539\u9020, Hepburn: kaiz\u014d; meaning \"modification\", \"rebuild\", \"remodel\" or \"reconfiguration\").";
        SpannableString spn = new SpannableString(desc);
        spn.setSpan(new StyleSpan(1), 0, 5, 0x21);
        spn.setSpan(new ForegroundColorSpan(Ui.TEXT), 0, 5, 0x21);
        TextView sub = Ui.subtitle(this, spn);
        sub.setText(spn);
        sub.setTextSize(2, 13.0f);
        sub.setPadding(0, Ui.dp(this, 3.0f), 0, 0);
        sub.setLineSpacing(0.0f, 1.3f);
        col.addView(sub);

        row.addView(col, new LinearLayout.LayoutParams(0, -2, 1.0f));
        return row;
    }

    private void kzSegPaint(TextView t, boolean on) {
        if (on) {
            t.setBackground(Ui.box(-14013907, 0, Ui.dp(this, 8.0f)));
            t.setTextColor(Ui.TEXT);
            t.setTypeface(Typeface.DEFAULT_BOLD);
        } else {
            t.setBackgroundColor(0);
            t.setTextColor(Ui.MUTED);
            t.setTypeface(Typeface.create("sans-serif-medium", 0));
        }
    }

    private void kzSegItem(LinearLayout parent, String label, int id, int current) {
        TextView t = Ui.text(this, label, 0xc, Ui.MUTED);
        t.setTextSize(2, 12.5f);
        int dpH = Ui.dp(this, 16.0f);
        int dpV = Ui.dp(this, 7.0f);
        t.setPadding(dpH, dpV, dpH, dpV);
        kzSegPaint(t, id == current);
        t.setOnClickListener(new Kz.Click(this, id + 2));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -2);
        if (id > 0) {
            lp.leftMargin = Ui.dp(this, 2.0f);
        }
        parent.addView(t, lp);
    }

    private View kzSegment() {
        LinearLayout col = Ui.column(this);
        TextView title = Ui.text(this, "root mode", 0xd, Ui.TEXT);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setPadding(0, 0, 0, Ui.dp(this, 10.0f));
        col.addView(title);

        LinearLayout row = Ui.rowBox(this);
        row.setBackground(Ui.box(Ui.SURFACE, 0, Ui.dp(this, 11.0f)));
        int pad = Ui.dp(this, 3.0f);
        row.setPadding(pad, pad, pad, pad);
        int current = policy.rootMode();
        kzSegItem(row, "auto", 0, current);
        kzSegItem(row, "always on", 1, current);
        kzSegItem(row, "manual", 2, current);
        col.addView(row, new LinearLayout.LayoutParams(-2, -2));
        return col;
    }

    private String kzRootDesc() {
        if (rootBusy) {
            return rootHeadline.isEmpty() ? "rooting the headset\u2026" : rootHeadline;
        }
        if (rooted) {
            return "stays on until the headset restarts";
        }
        if (Adb.connected()) {
            return "connected to the headset \u00b7 press root to start";
        }
        if (policy.paired() && Adb.hasIdentity()) {
            return "waiting for wireless debugging to connect\u2026";
        }
        if (policy.setupDone()) {
            return "not paired yet \u00b7 press root to pair";
        }
        return "finish setup to pair with the headset";
    }

    private View kzTrail(String label, int dotColor) {
        LinearLayout row = Ui.rowBox(this);
        if (dotColor != 0) {
            View dot = new View(this);
            dot.setBackground(Ui.box(dotColor, 0, Ui.dp(this, 3.0f)));
            int size = Ui.dp(this, 6.0f);
            LinearLayout.LayoutParams dotLp = new LinearLayout.LayoutParams(size, size);
            dotLp.rightMargin = Ui.dp(this, 8.0f);
            row.addView(dot, dotLp);
        }
        TextView t = Ui.text(this, label, 0xd, Ui.TEXT);
        t.setTextSize(2, 12.5f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        row.addView(t);
        return row;
    }

    private View kzStatus() {
        LinearLayout col = Ui.column(this);
        TextView title = Ui.text(this, "status", 0xd, Ui.TEXT);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        title.setPadding(0, 0, 0, Ui.dp(this, 10.0f));
        col.addView(title);

        String rootText = "off";
        int rootColor = 0;
        if (rooted) {
            rootText = "on";
            rootColor = Ui.C_GREEN;
        } else if (rootBusy) {
            rootText = "rooting";
            rootColor = Ui.C_ORANGE;
        }
        col.addView(Ui.iconRow(this, 0x7f020011, "root", kzRootDesc(), kzTrail(rootText, rootColor)));

        String daemonText = "stopped";
        int daemonColor = 0;
        if (rooted && rootState != null) {
            daemonText = rootState.toLowerCase();
            if ("Running".equals(rootState)) {
                daemonColor = Ui.C_GREEN;
            }
        }
        col.addView(Ui.iconRow(this, 0x7f020007, "daemon", "KumperSU", kzTrail(daemonText, daemonColor)));

        String suSub = policy.hideOn() ? "KumperHide active" : "KumperHide off";
        col.addView(Ui.iconRow(this, 0x7f02000b, "superuser apps", suSub, kzTrail(String.valueOf(policy.count()).concat(" granted"), 0)));

        String hideText = "off";
        int hideColor = 0;
        String hideSub = "needs root";
        if (rooted) {
            hideSub = hideState;
            if (hideState.startsWith("On")) {
                hideText = "on";
                hideColor = Ui.C_GREEN;
            }
        }
        col.addView(Ui.iconRow(this, 0x7f020013, "root hiding", hideSub, kzTrail(hideText, hideColor)));
        return col;
    }

    private View kzModeRow() {
        LinearLayout row = Ui.rowBox(this);
        row.setGravity(0x10);
        View action = kzRootAction();
        View segment = kzSegment();
        if (action != null) {
            row.addView(action, new LinearLayout.LayoutParams(0, -2, 1.0f));
            LinearLayout.LayoutParams segLp = new LinearLayout.LayoutParams(-2, -2);
            segLp.leftMargin = Ui.dp(this, 16.0f);
            row.addView(segment, segLp);
        } else {
            row.addView(segment, new LinearLayout.LayoutParams(-1, -2));
        }
        return row;
    }

    private View kzRootAction() {
        if (rootBusy) {
            LinearLayout panel = Ui.codePanel(this);
            rootLogView = Ui.text(this, rootLog.toString(), 0xc, Ui.CODE_TEXT);
            rootLogView.setTextIsSelectable(true);
            rootLogScroll = new ScrollView(this);
            rootLogScroll.addView(rootLogView);
            panel.addView(rootLogScroll, new LinearLayout.LayoutParams(-1, Ui.dp(this, 180.0f)));
            return panel;
        }
        if (rooted) {
            return null;
        }
        LinearLayout row = Ui.rowBox(this);
        Button btn = Ui.primary(this, "root");
        btn.setOnClickListener(v -> {
            click(v);
            btn.setEnabled(false);
            btn.setText("Starting\u2026");
            startRootFlow();
        });
        row.addView(btn, new LinearLayout.LayoutParams(Ui.dp(this, 160.0f), Ui.dp(this, 46.0f)));
        return row;
    }

    private View kzFooter() {
        LinearLayout row = Ui.rowBox(this);
        Button guide = Ui.button(this, "setup guide");
        guide.setOnClickListener(v -> {
            click(v);
            setupStep(0);
        });
        Button dev = developerButton();
        LinearLayout.LayoutParams guideLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        LinearLayout.LayoutParams devLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        devLp.leftMargin = Ui.dp(this, 10.0f);
        row.addView(guide, guideLp);
        row.addView(dev, devLp);
        return row;
    }

    private void loadApps() {
        if (io.isShutdown()) {
            return;
        }
        io.execute(this::loadAppsBg);
    }

    private void loadAppsBg() {
        List<Sys.App> list = Sys.apps(getApplicationContext());
        ui.post(() -> loadAppsUi(list));
    }

    private void loadAppsUi(List<Sys.App> list) {
        apps = list;
        if (page.equals("apps")) {
            fillAppList();
        }
    }

    private void kzStyleNav() {
        nav.setBackground(Ui.box(Ui.SIDE, Ui.LINE2, Ui.dp(this, 20.0f)));
        int pad = Ui.dp(this, 7.0f);
        nav.setPadding(pad, pad, pad, pad);
        nav.setGravity(0x10);
    }

    private boolean kzFallback(String page, String tabId) {
        if (!tabId.equals("tools") || !page.startsWith("tool:")) {
            return false;
        }
        return !page.equals("tool:tweaks") && !page.equals("tool:hide") && !page.equals("tool:logs") && !page.equals("tool:power");
    }

    private void kzSoundRow(LinearLayout parent) {
        kzSw = new Ui.Switch(this, sounds);
        LinearLayout row = Ui.iconRow(this, 0x7f020015, "sounds", "plays a tone when root toggles", kzSw);
        row.setOnClickListener(new Kz.Click(this, 1));
        parent.addView(row, wide());
    }

    public void kzClick(int id, View v) {
        if (id == 1) {
            kzSoundToggle(v);
            kzSw.setOn(sounds);
            return;
        }
        if (id < 2 || id > 4) {
            return;
        }
        click(v);
        int mode = id - 2;
        policy.rootMode(mode);
        if (mode != 2) {
            prepareAutoRoot();
        }
        ViewGroup segRow = (ViewGroup) v.getParent();
        for (int i = 0; i < 3; i++) {
            TextView item = (TextView) segRow.getChildAt(i);
            kzSegPaint(item, i == mode);
        }
    }

    private void kzSoundToggle(View v) {
        sounds = !sounds;
        soundLabel.setText(sounds ? "Sounds on" : "Sounds off");
        soundIcon.setImageResource(sounds ? 0x7f020015 : 0x7f020014);
        soundIcon.setColorFilter(sounds ? Ui.MUTED : Ui.FAINT, PorterDuff.Mode.SRC_IN);
        click(v);
    }

    private View logoMark(int dp) {
        int px = Ui.dp(this, (float) dp);
        int border = Math.max(Ui.dp(this, 3.0f), Math.round(px * 0.11f));
        FrameLayout frame = new FrameLayout(this);
        frame.setBackground(Ui.box(Ui.LOGO_BG, 0, px / 4));
        ImageView iv = new ImageView(this);
        iv.setImageResource(0x7f020000);
        int size = px - border * 2;
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(size, size, 0x11);
        frame.addView(iv, lp);
        return frame;
    }

    private Integer manualPort() {
        if (!pairManual) {
            return null;
        }
        String s = pairPortText.trim();
        if (s.isEmpty() || s.length() > 5) {
            return null;
        }
        try {
            int v = Integer.parseInt(s);
            if (v >= 1 && v <= 0xffff) {
                return v;
            }
            return null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private void maybeAutoRoot() {
        if (!autoRootPending || !policy.autoRoot() || !policy.setupDone() || !policy.paired()) {
            return;
        }
        if (!Adb.hasIdentity()) {
            return;
        }
        if (rooted || rootBusy) {
            autoRootPending = false;
            return;
        }
        if (!Adb.connected()) {
            return;
        }
        autoRootPending = false;
        policy.note("Rooting at headset start");
        startRootFlow();
    }

    private void onRootTool(LinearLayout parent) {
        parent.removeAllViews();
        TextView help = Ui.text(this, "Root goes away when the headset restarts, so these run each time you take root. Hold a command to remove it.", 0xd, Ui.MUTED);
        help.setPadding(Ui.dp(this, 2.0f), 0, 0, Ui.dp(this, 10.0f));
        parent.addView(help, wide());

        LinearLayout card = Ui.card(this);
        parent.addView(card, wide());
        int count = 0;
        for (String entry : policy.scripts()) {
            String[] parts = entry.split("\\|", 3);
            if (parts.length != 3) {
                continue;
            }
            if (count > 0) {
                addRule(card);
            }
            Ui.Switch sw = new Ui.Switch(this, "1".equals(parts[0]));
            LinearLayout row = Ui.iconRow(this, 0x7f02000f, parts[1], parts[2], sw);
            sw.setOnClickListener(v -> onRootToolToggle(sw, entry, v));
            row.setOnLongClickListener(v -> onRootToolRemove(entry, parent, v));
            Ui.ripple(row);
            card.addView(row, wide());
            count++;
        }
        if (count == 0) {
            TextView t = Ui.text(this, "No commands yet. Add one below.", 0xe, Ui.MUTED);
            int d14 = Ui.dp(this, 14.0f);
            int d18 = Ui.dp(this, 18.0f);
            t.setPadding(d14, d18, d14, d18);
            card.addView(t, wide());
        }

        LinearLayout panel = Ui.panel(this);
        addTop(parent, panel, 0xe);
        TextView addLabel = Ui.text(this, "Add a command", 0xe, Ui.TEXT);
        addLabel.setTypeface(Typeface.DEFAULT_BOLD);
        panel.addView(addLabel, wide());

        LinearLayout addRow = Ui.rowBox(this);
        addRow.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
        EditText nameField = Ui.field(this, "Name");
        EditText cmdField = Ui.field(this, "Command");
        Button addBtn = Ui.button(this, "Add");
        LinearLayout.LayoutParams nameLp = new LinearLayout.LayoutParams(Ui.dp(this, 120.0f), -2);
        addRow.addView(nameField, nameLp);
        LinearLayout.LayoutParams cmdLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        cmdLp.leftMargin = Ui.dp(this, 8.0f);
        cmdLp.rightMargin = Ui.dp(this, 8.0f);
        addRow.addView(cmdField, cmdLp);
        addRow.addView(addBtn);
        addBtn.setOnClickListener(v -> onRootToolAdd(nameField, cmdField, parent, v));
        panel.addView(addRow, wide());
    }

    private void onRootToolToggle(Ui.Switch sw, String entry, View v) {
        click(v);
        boolean on = !sw.isOn();
        sw.setOn(on);
        policy.setScript(entry, on);
    }

    private boolean onRootToolRemove(String entry, LinearLayout parent, View v) {
        policy.removeScript(entry);
        onRootTool(parent);
        toast("Removed");
        return true;
    }

    private void onRootToolAdd(EditText nameField, EditText cmdField, LinearLayout parent, View v) {
        click(v);
        if (nameField.getText().length() == 0 || cmdField.getText().length() == 0) {
            toast("Give it a name and a command");
            return;
        }
        policy.addScript(nameField.getText().toString(), cmdField.getText().toString());
        onRootTool(parent);
    }

    private void openVault() {
        if (mainStarted) {
            return;
        }
        startScreen("Starting\u2026", false);
        Context ctx = getApplicationContext();
        io.execute(() -> openVaultBg(ctx));
    }

    private void openVaultBg(Context ctx) {
        boolean ok = Vault.open(ctx);
        ui.post(() -> openVaultUi(ok));
    }

    private void openVaultUi(boolean ok) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (ok) {
            startMain();
        } else {
            startScreen("Kaizoku's protected files could not be opened. Install the original APK again.", true);
        }
    }

    private void outputTool(LinearLayout parent, String cmd, boolean needsRoot) {
        LinearLayout panel = Ui.codePanel(this);
        TextView label = Ui.mono(this, "Reading\u2026", 0xc, Ui.CODE_TEXT);
        label.setTextIsSelectable(true);
        panel.addView(label, wide());
        parent.addView(panel, wide());
        boolean useRoot = needsRoot && rooted;
        io.execute(() -> outputToolBg(useRoot, cmd, label));
    }

    private void outputToolBg(boolean useRoot, String cmd, TextView label) {
        Shell.Out out = Shell.run(useRoot, cmd);
        ui.post(() -> label.setText(out.text.isEmpty() ? "(nothing)" : out.text));
    }

    private void paintPairLine() {
        if (!Adb.supported()) {
            pairPortLine.setText("Wireless debugging pairing needs Android 12 or later.");
            pairPortLine.setTextColor(Ui.MUTED);
            if (pairPaint != null) {
                pairPaint.run();
            }
            return;
        }
        Integer port = Adb.pairingPort();
        Integer manual = manualPort();
        if (Adb.connected()) {
            pairPortLine.setText("Connected to the headset's ADB shell.");
            pairPortLine.setTextColor(Ui.LEAF);
        } else if (connBusy) {
            pairPortLine.setText("Paired. Looking for the ADB connection port\u2026");
            pairPortLine.setTextColor(Ui.MUTED);
        } else if (port != null) {
            pairPortLine.setText("Pairing port " + port + " found. Type the six digits.");
            pairPortLine.setTextColor(Ui.LEAF);
        } else if (pairDone) {
            pairPortLine.setText("Paired. Turn Wireless debugging on and wait for the connection port\u2026");
            pairPortLine.setTextColor(Ui.MUTED);
        } else if (manual != null) {
            pairPortLine.setText("Using port " + manual + " from Android's pairing window. Type the six digits.");
            pairPortLine.setTextColor(Ui.LEAF);
        } else if (!pairSearchError.isEmpty()) {
            pairPortLine.setText("Pairing port search failed: " + pairSearchError + ". Trying again\u2026");
            pairPortLine.setTextColor(Ui.MUTED);
        } else if (pairManual && !pairPortText.trim().isEmpty()) {
            pairPortLine.setText("Type a port number from 1 to 65535.");
            pairPortLine.setTextColor(Ui.MUTED);
        } else if (pairManual) {
            pairPortLine.setText("Pairing port not found. Type the port from Android's pairing window.");
            pairPortLine.setTextColor(Ui.FAINT);
        } else {
            pairPortLine.setText("Looking for the pairing port\u2026 Keep Android's pairing window open.");
            pairPortLine.setTextColor(Ui.FAINT);
        }
        if (pairPaint != null) {
            pairPaint.run();
        }
    }

    public void kzHover(int index, MotionEvent event) {
        if (index >= tabs.size() || index < 0) {
            return;
        }
        Tab tab = tabs.get(index);
        int action = event.getActionMasked();
        if (action == 0x9) {
            tipShow(tab);
            return;
        }
        if (action == 0xa && !tab.sel) {
            tipHide(tab);
        }
    }

    private void paintTab(Tab tab, boolean sel) {
        tab.sel = sel;
        if (sel) {
            tipShow(tab);
        } else {
            tipHide(tab);
        }
        tab.label.setTextColor(sel ? Ui.TEXT : Ui.MUTED);
        tab.label.setTypeface(Typeface.DEFAULT, sel ? 1 : 0);
        tab.icon.setColorFilter(sel ? Ui.TEXT : Ui.MUTED, PorterDuff.Mode.SRC_IN);
        tab.view.setBackground(Ui.tabBg(this, sel));
    }

    private void tipShow(Tab tab) {
        TextView label = tab.label;
        label.measure(0, 0);
        float w = label.getMeasuredWidth();
        float h = label.getMeasuredHeight();
        LinearLayout tabView = tab.view;
        float x = tabView.getX() + nav.getX() + tabView.getWidth() / 2.0f - w / 2.0f;
        float y = tabView.getY() - h - Ui.dp(this, 8.0f);
        float downY = Ui.dp(this, 6.0f);
        label.setX(x);
        label.setY(y);
        label.setTranslationY(downY);
        label.setAlpha(0.0f);
        label.setVisibility(View.VISIBLE);
        label.animate()
                .translationY(0.0f)
                .alpha(1.0f)
                .setDuration(0x8c)
                .setInterpolator(new DecelerateInterpolator())
                .start();
    }

    private void tipHide(Tab tab) {
        TextView label = tab.label;
        label.animate()
                .translationY(Ui.dp(this, 6.0f))
                .alpha(0.0f)
                .setDuration(0x64)
                .withEndAction(new Kz.HideLabel(label))
                .start();
    }

    private void paintTerm(TextView prompt) {
        if (termView != null) {
            termView.setText(termOut.toString());
        }
        if (prompt != null) {
            prompt.setText(shellRoot ? "#" : "$");
        }
        if (termScroll != null) {
            termScroll.post(() -> termScroll.fullScroll(0x82));
        }
    }

    private void pairChanged() {
        if (inSetup && setupAt == 2 && pairPortLine != null) {
            paintPairLine();
        }
    }

    private Integer pairPortNow() {
        Integer port = Adb.pairingPort();
        return port != null ? port : manualPort();
    }

    private void pcTool(LinearLayout parent) {
        TextView help = Ui.text(this, "Turns on wireless adb so your computer can connect. Needs root.", 0xd, Ui.MUTED);
        help.setPadding(Ui.dp(this, 2.0f), 0, 0, Ui.dp(this, 10.0f));
        parent.addView(help, wide());

        LinearLayout panel = Ui.panel(this);
        TextView status = Ui.mono(this, "Off", 0xd, Ui.TEXT);
        panel.addView(status, wide());
        Button btn = Ui.button(this, "Turn on, port 5555");
        btn.setOnClickListener(v -> pcToolClick(status, v));
        LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(-2, -2);
        btnLp.topMargin = Ui.dp(this, 12.0f);
        panel.addView(btn, btnLp);
        parent.addView(panel, wide());
    }

    private void pcToolClick(TextView status, View v) {
        click(v);
        if (!rooted) {
            toast("Take root first");
            return;
        }
        io.execute(() -> pcToolBg(status));
    }

    private void pcToolBg(TextView status) {
        Shell.run(true, "setprop service.adb.tcp.port 5555");
        Shell.run(true, "stop adbd");
        Shell.Out start = Shell.run(true, "start adbd");
        Shell.Out ip = Shell.run(false, "ip route get 1 2>/dev/null | awk '{print $7; exit}'");
        ui.post(() -> pcToolDone(ip, status, start));
    }

    private void pcToolDone(Shell.Out ip, TextView status, Shell.Out start) {
        String text;
        String ipText = ip.text.trim();
        if (start.ok()) {
            if (ipText.isEmpty()) {
                ipText = "<headset ip>";
            }
            text = "On. From your computer:\nadb connect " + ipText + ":5555";
        } else {
            text = "Could not turn it on.";
        }
        status.setText(text);
        policy.note("Turned on wireless adb for a computer");
    }

    private void powerTool(LinearLayout parent) {
        String[][] actions = {
                {"Restart", "reboot", "Root goes away"},
                {"Recovery", "reboot recovery", "Puts the device into recovery mode. The device will show \"No command\", this does NOT mean your headset is bricked, it simply means the recovery mode menu is hidden and it is waiting for your input. You can fix this by holding the power button."},
                {"Bootloader", "reboot bootloader", "Sends your meta quest into the android bootloader, which allows you to factory reset your device. Only use if absolutely necessary."},
        };
        LinearLayout card = Ui.card(this);
        parent.addView(card, wide());
        for (int i = 0; i < 3; i++) {
            String[] entry = actions[i];
            if (i > 0) {
                addRule(card);
            }
            Button btn = Ui.button(this, entry[0]);
            LinearLayout row = Ui.iconRow(this, 0x7f020011, entry[0], entry[2], btn);
            btn.setOnClickListener(v -> powerToolClick(entry, v));
            row.setOnClickListener(v -> btn.performClick());
            Ui.ripple(row);
            card.addView(row, wide());
        }
    }

    private void powerToolClick(String[] entry, View v) {
        click(v);
        if (!rooted) {
            toast("Take root first");
            return;
        }
        String message;
        if ("Recovery".equals(entry[0])) {
            message = "Puts the device into recovery mode. The device will show \"No command\", this does NOT mean your headset is bricked, it simply means the recovery mode menu is hidden and it is waiting for your input. You can fix this by holding the power button.";
        } else if ("Bootloader".equals(entry[0])) {
            message = "Sends your meta quest into the android bootloader, which allows you to factory reset your device. Only use if absolutely necessary.";
        } else {
            message = "The headset will " + entry[0].toLowerCase(Locale.US) + " now. Root goes away.";
        }
        Ui.confirm(this, entry[0] + "?", message, "Yes", "No", new Kz.RunClick((dialog, which) -> io.execute(() -> Shell.run(true, entry[1]))));
    }

    private void prepareAutoRoot() {
        io.execute(this::prepareAutoRootBg);
    }

    private void prepareAutoRootBg() {
        grantStartPermissions();
        int result = Sys.enableWirelessDebugging(this);
        if (result < 0 && Shell.haveRoot()) {
            Shell.run(true, "settings put global adb_wifi_enabled 1");
            result = Sys.enableWirelessDebugging(this);
        }
        int finalResult = result;
        ui.post(() -> prepareAutoRootUi(finalResult));
    }

    private void prepareAutoRootUi(int result) {
        String msg;
        if (result == 1) {
            msg = "Wireless debugging is on. Kaizoku takes root when the headset starts.";
        } else if (result == 0) {
            msg = "Android asks to allow Wireless debugging. Tap Allow.";
        } else {
            msg = "Saved. To let Kaizoku turn Wireless debugging on, pair it in Setup first.";
        }
        toast(msg);
    }

    private void runLine(String cmd, TextView view) {
        termOut.append(shellRoot ? "# " : "$ ").append(cmd).append('\n');
        if (!cmd.trim().isEmpty()) {
            termHistory.add(cmd);
            termAt = termHistory.size();
        }
        if (cmd.trim().equals("clear")) {
            termOut.setLength(0);
            paintTerm(view);
            return;
        }
        String result = Native.shellRun(shellRoot, cmd, rooted);
        if (result == null || result.length() < 2) {
            paintTerm(view);
            return;
        }
        boolean newShellRoot = result.charAt(0) == '1';
        boolean running = result.charAt(1) == '1';
        String body = result.substring(2);
        shellRoot = newShellRoot;
        if (!body.isEmpty()) {
            termOut.append(body).append('\n');
        }
        if (!running) {
            paintTerm(view);
            return;
        }
        boolean rootSnapshot = shellRoot;
        paintTerm(view);
        io.execute(() -> runLineBg(rootSnapshot, cmd, view));
    }

    private void runLineBg(boolean useRoot, String cmd, TextView view) {
        Shell.Out out = Shell.run(useRoot, cmd);
        ui.post(() -> runLineUi(out, view));
    }

    private void runLineUi(Shell.Out out, TextView view) {
        termOut.append(out.text);
        paintTerm(view);
    }

    private static final String[] SETUP_TITLES = {"Developer mode", "Wireless debugging", "Pair"};

    private void setupStep(int step) {
        setupAt = step;
        inSetup = true;
        pairPortLine = null;
        pairPaint = null;
        content.removeAllViews();
        for (Tab tab : tabs) {
            paintTab(tab, false);
        }

        LinearLayout box = pageBox();
        int pad36 = Ui.dp(this, 36.0f);
        int pad26 = Ui.dp(this, 26.0f);
        int pad22 = Ui.dp(this, 22.0f);
        box.setPadding(pad36, pad26, pad36, pad22);

        LinearLayout card = Ui.card(this);
        LinearLayout stepsRow = Ui.rowBox(this);
        int pad10 = Ui.dp(this, 10.0f);
        stepsRow.setPadding(pad10, pad10, pad10, pad10);
        for (int i = 0; i < 3; i++) {
            boolean active = i == step;
            boolean done = i < step;
            LinearLayout segment = Ui.rowBox(this);
            segment.setGravity(0x10);
            int bg = active ? Ui.LEAF_SOFT : 0;
            int border = active ? Ui.LEAF : Ui.LINE;
            segment.setBackground(Ui.box(bg, border, Ui.dp(this, 18.0f)));
            int p6 = Ui.dp(this, 6.0f);
            segment.setPadding(p6, p6, p6, p6);
            if (done) {
                segment.addView(Ui.icon(this, 0x7f020005, 0xe, Ui.LEAF));
            } else {
                TextView num = Ui.text(this, String.valueOf(i + 1), 0xb, active ? Ui.LEAF : Ui.FAINT);
                num.setTypeface(Typeface.DEFAULT_BOLD);
                segment.addView(num);
            }
            TextView label = Ui.text(this, " " + SETUP_TITLES[i], 0xb, active ? Ui.LEAF : Ui.MUTED);
            label.setTypeface(Typeface.DEFAULT_BOLD);
            segment.addView(label);
            LinearLayout.LayoutParams segLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
            if (i > 0) {
                segLp.leftMargin = Ui.dp(this, 8.0f);
            }
            stepsRow.addView(segment, segLp);
        }
        card.addView(stepsRow, wide());
        box.addView(card, wide());

        LinearLayout panel = Ui.panel(this);
        LinearLayout column = Ui.column(this);
        column.setPadding(0, Ui.dp(this, 12.0f), 0, 0);

        if (step == 0) {
            TextView title = Ui.title(this, "Turn on developer mode");
            column.addView(title, wide());
            TextView help = help("1.  On your phone, open the Meta Horizon app, go to Devices, your headset, Headset settings, and switch Developer Mode on.\n\n2.  Back here, press Open Android Settings. That is Android's own settings, never the Quest panel. Under About, tap Build number seven times.");
            column.addView(help, wide());
            LinearLayout row = Ui.rowBox(this);
            Button openSettings = Ui.button(this, "Open Android Settings");
            openSettings.setOnClickListener(this::setupStepOpenAbout);
            Button next = Ui.primary(this, "Next");
            next.setOnClickListener(v -> {
                click(v);
                setupStep(1);
            });
            row.addView(openSettings);
            row.addView(next, gap());
            column.addView(row, wide());
        } else if (step == 1) {
            TextView title = Ui.title(this, "Turn on wireless debugging");
            column.addView(title, wide());
            TextView help = help("1.  Press Open Wireless debugging. Android's developer options open.\n\n2.  Tap the words Wireless debugging, not only the switch, turn it on and allow your Wi\u2011Fi.\n\n3.  Tap Pair device with pairing code and leave that window open.");
            column.addView(help, wide());
            Button openWireless = Ui.button(this, "Open Wireless debugging");
            openWireless.setOnClickListener(this::setupStepOpenWireless);
            column.addView(openWireless, wide());
            LinearLayout row = Ui.rowBox(this);
            row.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
            Button back = Ui.button(this, "Back");
            back.setOnClickListener(v -> {
                click(v);
                setupStep(0);
            });
            Button next = Ui.primary(this, "I see the code");
            next.setOnClickListener(v -> {
                click(v);
                setupStep(2);
            });
            row.addView(back);
            row.addView(next, gap());
            column.addView(row, wide());
        } else {
            setupStepPair(box, column);
        }

        panel.addView(column, wide());
        addTop(box, panel, 0xe);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(box, new FrameLayout.LayoutParams(-1, -2));
        content.addView(scroll, new FrameLayout.LayoutParams(-1, -1));
    }

    private void setupStepOpenAbout(View v) {
        click(v);
        if (!Sys.openAbout(this)) {
            toast("Android's settings would not open. Open Settings, About by hand.");
        }
    }

    private void setupStepOpenWireless(View v) {
        click(v);
        if (!Sys.openWirelessDebugging(this)) {
            toast("That page would not open. Settings, Developer options, Wireless debugging.");
        }
    }

    private void setupStepPair(LinearLayout box, LinearLayout column) {
        if (Adb.connected()) {
            pairDone = true;
        }
        if (!pairDone) {
            if (policy.paired() && Adb.hasIdentity()) {
                pairDone = true;
            } else if (!pairWatchOn) {
                pairSearchError = "";
                pairWatchOn = true;
                Adb.startPairingWatch();
            }
        }
        if (pairDone && !Adb.connected() && !connWatchOn) {
            connWatchOn = true;
            connBusy = true;
            Adb.startConnectionWatch();
        }

        TextView title = Ui.title(this, "Pair Kaizoku with the headset");
        column.addView(title, wide());
        TextView help = help("1.  Press Open Wireless debugging. Android's developer options open.\n\n2.  Tap the words Wireless debugging, turn it on, then tap Pair device with pairing code. Keep that window open.\n\n3.  Kaizoku finds the pairing port itself. Type the six digits here and press Pair.\n\nGroot uses this headset's own ADB shell to root it. It pairs once, then reconnects by itself while Wireless debugging is on.");
        column.addView(help, wide());

        pairPortLine = Ui.text(this, "", 0xd, Ui.MUTED);
        pairPortLine.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
        column.addView(pairPortLine, wide());
        paintPairLine();

        if (!pairDone && !Adb.connected()) {
            LinearLayout row = Ui.rowBox(this);
            row.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
            EditText codeField = Ui.field(this, "6-digit code");
            codeField.setText(pairCode);
            codeField.setSelection(pairCode.length());
            codeField.setInputType(2);
            codeField.setTypeface(Typeface.MONOSPACE);
            codeField.setTextSize(2, 20.0f);
            row.addView(codeField, new LinearLayout.LayoutParams(Ui.dp(this, 180.0f), -2));

            Button pairBtn = Ui.primary(this, "Pair");
            row.addView(pairBtn, gap());

            EditText portField = Ui.field(this, "Port");
            portField.setText(pairPortText);
            portField.setSelection(pairPortText.length());
            portField.setInputType(2);
            portField.setTypeface(Typeface.MONOSPACE);
            LinearLayout.LayoutParams portLp = new LinearLayout.LayoutParams(Ui.dp(this, 110.0f), -2);
            portLp.leftMargin = Ui.dp(this, 10.0f);
            row.addView(portField, portLp);
            column.addView(row, wide());

            TextView note = Ui.text(this, pairNote, 0xd, Ui.MUTED);
            note.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
            column.addView(note, wide());

            Runnable paint = () -> setupStepPaintPair(codeField, pairBtn, note);
            pairPaint = paint;
            paint.run();

            codeField.addTextChangedListener(new TextWatcher() {
                public void beforeTextChanged(CharSequence s, int start, int count, int after) {
                }

                public void onTextChanged(CharSequence s, int start, int before, int count) {
                }

                public void afterTextChanged(Editable s) {
                    pairCode = s.toString();
                    paint.run();
                }
            });
            portField.addTextChangedListener(new TextWatcher() {
                public void beforeTextChanged(CharSequence s, int start, int count, int after) {
                }

                public void onTextChanged(CharSequence s, int start, int before, int count) {
                }

                public void afterTextChanged(Editable s) {
                    pairPortText = s.toString();
                    paintPairLine();
                }
            });

            if (!pairManual) {
                ui.postDelayed(this::setupStepAutoManual, 0x1770);
            }

            pairBtn.setOnClickListener(this::setupStepPairClick);

            LinearLayout wirelessRow = Ui.rowBox(this);
            wirelessRow.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
            Button openWireless = Ui.button(this, "Open Wireless debugging");
            openWireless.setOnClickListener(this::setupStepOpenWireless);
            wirelessRow.addView(openWireless);
            column.addView(wirelessRow, wide());
        } else if (pairDone && !Adb.connected()) {
            LinearLayout row = Ui.rowBox(this);
            row.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
            Button openWireless = Ui.button(this, "Open Wireless debugging");
            openWireless.setOnClickListener(this::setupStepOpenWireless);
            Button pairAgain = Ui.button(this, "Pair again");
            pairAgain.setOnClickListener(this::setupStepForget);
            row.addView(openWireless);
            row.addView(pairAgain, gap());
            column.addView(row, wide());
        }

        if (!pairNote.isEmpty()) {
            int color = Adb.connected() ? Ui.LEAF : pairBusy ? Ui.MUTED : Ui.TEXT;
            TextView noteText = Ui.text(this, pairNote, 0xd, color);
            noteText.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
            column.addView(noteText, wide());
        }

        LinearLayout finalRow = Ui.rowBox(this);
        finalRow.setPadding(0, Ui.dp(this, 14.0f), 0, 0);
        Button back = Ui.button(this, "Back");
        back.setOnClickListener(this::setupStepBack);
        Button finish = Ui.primary(this, "Finish");
        finish.setOnClickListener(this::setupStepFinish);
        finalRow.addView(back);
        finalRow.addView(finish, gap());
        column.addView(finalRow, wide());
    }

    private void setupStepPaintPair(EditText codeField, Button pairBtn, TextView note) {
        Integer port = pairPortNow();
        boolean codeOk = Native.pairingCodeOk(pairCode);
        boolean canPair = port != null && codeOk && !pairBusy;
        boolean portKnown = !(pairManual && Adb.pairingPort() == null);
        codeField.setVisibility(portKnown ? View.GONE : View.VISIBLE);
        pairBtn.setEnabled(canPair);
        pairBtn.setAlpha(canPair ? 1.0f : 0.45f);
        if (pairCode.isEmpty()) {
            note.setText("");
        } else if (codeOk) {
            if (port == null) {
                note.setText("That looks like a pairing code. Waiting for the pairing port.");
            } else {
                note.setText("That looks like a pairing code.");
            }
            note.setTextColor(Ui.LEAF);
        } else {
            note.setText("A pairing code is six digits.");
            note.setTextColor(Ui.MUTED);
        }
    }

    private void setupStepAutoManual() {
        if (inSetup && setupAt == 2 && pairPortLine != null && !pairDone
                && !Adb.connected() && Adb.pairingPort() == null && !pairManual) {
            pairManual = true;
            paintPairLine();
        }
    }

    private void setupStepPairClick(View v) {
        click(v);
        Integer port = pairPortNow();
        if (port == null || !Native.pairingCodeOk(pairCode) || pairBusy) {
            return;
        }
        pairBusy = true;
        pairNote = "Pairing\u2026 Keep the pairing window open.";
        setupStep(2);
        Adb.pair(port, pairCode, this::setupStepPairDone);
    }

    private void setupStepPairDone(boolean ok, String msg) {
        pairBusy = false;
        if (ok) {
            pairDone = true;
            policy.paired(true);
            pairNote = "";
            pairWatchOn = false;
            Adb.stopPairingWatch();
            connWatchOn = true;
            connBusy = true;
            Adb.startConnectionWatch();
            policy.note("Paired Kaizoku with the headset's wireless debugging");
            setupStep(2);
        } else {
            pairDone = false;
            pairNote = "Pairing failed: " + msg + ". Keep the window open and tap Pair again.";
            setupStep(2);
        }
    }

    private void setupStepForget(View v) {
        click(v);
        policy.paired(false);
        pairDone = false;
        pairNote = "";
        pairCode = "";
        pairPortText = "";
        pairManual = false;
        pairSearchError = "";
        connBusy = false;
        if (pairWatchOn) {
            pairWatchOn = false;
            Adb.stopPairingWatch();
        }
        if (connWatchOn) {
            connWatchOn = false;
            Adb.stopConnectionWatch();
        }
        Adb.forgetIdentity();
        setupStep(2);
    }

    private void setupStepBack(View v) {
        click(v);
        setupStep(1);
    }

    private void setupStepFinish(View v) {
        click(v);
        if (pairWatchOn) {
            pairWatchOn = false;
            Adb.stopPairingWatch();
        }
        policy.setupDone(true);
        show("home");
        checkRoot(false);
    }

    private void startMain() {
        if (mainStarted) {
            return;
        }
        mainStarted = true;
        io.execute(this::openVaultWipeStage);

        root = new FrameLayout(this);
        root.setBackgroundColor(Ui.BG);

        LinearLayout appColumn = Ui.column(this);
        appColumn.setBackgroundColor(Ui.APP);

        nav = Ui.rowBox(this);
        kzStyleNav();
        kzBuildNav();
        kzSoundViews();
        View topline = kzTopline();
        appColumn.addView(topline, wide());

        content = new FrameLayout(this);
        appColumn.addView(content, new LinearLayout.LayoutParams(-1, 0, 1.0f));

        root.addView(appColumn, new FrameLayout.LayoutParams(-1, -1));
        FrameLayout.LayoutParams navLp = new FrameLayout.LayoutParams(-2, -2, 0x51);
        navLp.bottomMargin = Ui.dp(this, 20.0f);
        root.addView(nav, navLp);

        setContentView(root);

        Adb.init(getApplicationContext());
        Adb.setWatcher(new Adb.Watcher() {
            public void onConnected(boolean ok) {
                connBusy = false;
                if (ok) {
                    pairDone = true;
                    policy.paired(true);
                    pairNote = "";
                    if (pairWatchOn) {
                        pairWatchOn = false;
                        Adb.stopPairingWatch();
                    }
                    if (policy.setupDone()) {
                        checkRoot(false);
                    }
                    io.execute(MainActivity.this::grantStartPermissions);
                    maybeAutoRoot();
                } else {
                    if (pairDone) {
                        pairNote = "The ADB link closed. Kaizoku reconnects by itself while Wireless debugging is on.";
                    }
                }
                if (inSetup) {
                    setupStep(setupAt);
                }
            }

            public void onConnectionPort(Integer port) {
                connBusy = port != null;
                pairChanged();
            }

            public void onLog(String line) {
            }

            public void onPairingError(String msg) {
                pairSearchError = msg;
                pairWatchOn = false;
                if (inSetup && setupAt == 2 && pairPortLine != null) {
                    paintPairLine();
                    ui.postDelayed(MainActivity.this::retryPairWatch, 0x7d0);
                }
            }

            public void onPairingPort(Integer port) {
                pairSearchError = "";
                pairChanged();
            }
        });

        if (Adb.hasIdentity()) {
            connWatchOn = true;
            Adb.startConnectionWatch();
        }

        termOut.append("Kaizoku shell. Type help.\n");
        loadApps();
        checkRoot(false);

        if (policy.setupDone()) {
            show("home");
        } else {
            setupStep(0);
        }
        maybeAutoRoot();
        askWirelessAtBoot();

        watcher = new BroadcastReceiver() {
            public void onReceive(Context ctx, Intent intent) {
                ui.removeCallbacks(appsReload);
                ui.postDelayed(appsReload, 0x15e);
            }
        };
        IntentFilter filter = new IntentFilter();
        filter.addAction(Intent.ACTION_PACKAGE_ADDED);
        filter.addAction(Intent.ACTION_PACKAGE_REMOVED);
        filter.addAction(Intent.ACTION_PACKAGE_REPLACED);
        filter.addDataScheme("package");
        if (Build.VERSION.SDK_INT >= 0x21) {
            registerReceiver(watcher, filter, RECEIVER_EXPORTED);
        } else {
            registerReceiver(watcher, filter);
        }
    }

    private void openVaultWipeStage() {
        Rooter.wipeStage(getApplicationContext());
    }

    private void startRootFlow() {
        if (rootBusy) {
            return;
        }
        if (!Adb.hasIdentity() || !policy.paired()) {
            toast("Pair Kaizoku first: Setup, Wireless debugging, six-digit code.");
            policy.setupDone(false);
            setupStep(2);
            return;
        }
        rootBusy = true;
        rootLog.setLength(0);
        rootHeadline = "Rooting the headset\u2026";
        rootLog.append("Starting. Keep Kaizoku open.\n");
        show("home");
        io.execute(this::startRootFlowBg);
    }

    private void startRootFlowBg() {
        Rooter.Result result = Rooter.run(this, this::appendRootLog);
        if (!result.ok) {
            ui.post(() -> startRootFlowFailed(result));
            return;
        }
        Tweaks.showIndicator(policy);
        ui.post(() -> {
            rootHeadline = "Root is on. Turning root hiding on\u2026";
            appendRootLog("== Root hiding ==");
        });
        Hider.Status hideStatus = Hider.sync(this, policy);
        ui.post(() -> appendRootLog("  " + Hider.summary(hideStatus, policy)));
        String tweaksMsg = Tweaks.applyEnabled(policy);
        if (!tweaksMsg.isEmpty()) {
            ui.post(() -> appendRootLog("  " + tweaksMsg));
        }
        if (policy.hideOn()) {
            String stealth = Hider.stealth();
            if (stealth != null && stealth.contains("kumper_stealth=ok") && stealth.contains("kumper_hide_list=enforced")) {
                ui.post(() -> appendRootLog("  Meta App Safety hidden; old root traces cleaned; stock props set."));
            } else {
                ui.post(() -> appendRootLog("  WARNING: stock props or Meta App Safety hiding did not fully apply. Press Apply now in Tools, Root hiding."));
            }
        }
        grantStartPermissions();
        if (Sys.enableWirelessDebugging(this) < 0) {
            Shell.run(true, "settings put global adb_wifi_enabled 1");
        }
        boolean bypassInstalled = Sys.installed(this, "com.stripes.bypass");
        boolean needsReload = hideStatus.ok && hideStatus.engineActive();
        boolean reloadFailed = hideStatus.ok && policy.hideOn() && !hideStatus.engineActive();
        policy.note("Kaizoku rooted the headset");
        if (reloadFailed) {
            ui.post(() -> {
                rooted = true;
                shellRoot = true;
                rootBusy = false;
                rootHeadline = "Root is on. Restarting the apps to turn KumperHide on\u2026";
                appendRootLog("  KumperHide idle: restarting the apps to load it (about 30 s).");
                toast("Root is on. Restarting the apps to turn KumperHide on.");
            });
            policy.note("Restarted the apps to turn KumperHide on");
            String reload = Hider.reload(true);
            boolean reloadOk = reload != null && reload.contains("KUMPER_RELOAD_REQUESTED");
            if (!reloadOk) {
                policy.note("The app restart did not go through");
                ui.post(() -> {
                    rootBusy = false;
                    rootHeadline = "";
                    appendRootLog("  WARNING: the app restart request did not go through.");
                    toast("Root is on, but KumperHide is not active yet. Press Reload apps in Tools, Root hiding.");
                    refreshRootStatus();
                    show("home");
                });
            }
            return;
        }
        ui.post(() -> startRootFlowDone(bypassInstalled, needsReload));
    }

    private void startRootFlowFailed(Rooter.Result result) {
        rootBusy = false;
        rootHeadline = "";
        show("home");
        policy.note("Root failed: " + result.message);
        toast(result.message);
    }

    private void startRootFlowDone(boolean bypassInstalled, boolean hideActive) {
        rooted = true;
        shellRoot = true;
        rootBusy = false;
        rootHeadline = "";
        refreshRootStatus();
        show("home");
        if (bypassInstalled) {
            appendRootLog("  Opening Stripes Bypass.");
            if (Sys.launch(this, "com.stripes.bypass")) {
                toast("Root is on. Opening Stripes Bypass.");
            } else {
                toast("Root is on, but Stripes Bypass would not open.");
            }
        } else {
            toast(hideActive ? "Root is on. Root hiding is active." : "Root is on.");
        }
    }

    private void startScreen(String message, boolean isError) {
        LinearLayout column = Ui.column(this);
        column.setBackgroundColor(Ui.BG);
        column.setGravity(0x11);
        int padH = Ui.dp(this, 28.0f);
        int padV = Ui.dp(this, 24.0f);
        column.setPadding(padH, padV, padH, padV);

        LinearLayout.LayoutParams logoLp = new LinearLayout.LayoutParams(Ui.dp(this, 96.0f), Ui.dp(this, 96.0f));
        logoLp.gravity = 1;
        column.addView(logoMark(0x60), logoLp);

        TextView title = Ui.title(this, "Kaizoku");
        title.setTextSize(2, 28.0f);
        title.setTextColor(Ui.LEAF);
        title.setGravity(0x11);
        title.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
        column.addView(title, wide());

        TextView msg = Ui.text(this, message, 0xf, isError ? Ui.TEXT : Ui.MUTED);
        msg.setGravity(0x11);
        msg.setPadding(0, Ui.dp(this, 8.0f), 0, 0);
        column.addView(msg, wide());

        if (isError) {
            Button retry = Ui.primary(this, "Try again");
            retry.setOnClickListener(v -> {
                click(v);
                openVault();
            });
            LinearLayout.LayoutParams retryLp = new LinearLayout.LayoutParams(-2, -2);
            retryLp.topMargin = Ui.dp(this, 18.0f);
            retryLp.gravity = 1;
            column.addView(retry, retryLp);
        }
        setContentView(column);
    }

    private View statusRow(String label, String value, int color) {
        LinearLayout row = Ui.rowBox(this);
        int p12 = Ui.dp(this, 12.0f);
        row.setPadding(p12, p12, p12, p12);
        TextView labelView = Ui.text(this, label, 0xe, Ui.MUTED);
        row.addView(labelView, new LinearLayout.LayoutParams(0, -2, 1.0f));
        TextView valueView = Ui.text(this, value, 0xe, color);
        valueView.setTypeface(Typeface.DEFAULT_BOLD);
        row.addView(valueView);
        return row;
    }

    private View termPage() {
        LinearLayout box = pageBox();
        box.addView(pageHead("Terminal", "Run commands on the headset. Type help for the command list."), wide());

        LinearLayout panel = Ui.codePanel(this);
        int p14 = Ui.dp(this, 14.0f);
        int p12 = Ui.dp(this, 12.0f);
        int p8 = Ui.dp(this, 8.0f);
        panel.setPadding(p14, p12, p14, p8);

        termView = Ui.mono(this, termOut.toString(), 0xd, Ui.CODE_TEXT);
        termView.setTextIsSelectable(true);
        termScroll = new ScrollView(this);
        termScroll.addView(termView);
        panel.addView(termScroll, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        addRule(panel);

        LinearLayout inputRow = Ui.rowBox(this);
        int p9 = Ui.dp(this, 9.0f);
        int p4 = Ui.dp(this, 4.0f);
        inputRow.setPadding(0, p9, 0, p4);
        TextView prompt = Ui.mono(this, shellRoot ? "#" : "$", 0xe, Ui.LEAF);
        prompt.setTypeface(Typeface.MONOSPACE, 1);
        inputRow.addView(prompt);

        EditText commandField = new EditText(this);
        commandField.setSingleLine(true);
        commandField.setBackground(null);
        commandField.setHint("Type a command");
        commandField.setHintTextColor(Ui.FAINT);
        commandField.setTextColor(Ui.TEXT);
        commandField.setTypeface(Typeface.MONOSPACE);
        commandField.setTextSize(2, 14.0f);
        commandField.setImeOptions(0x10000006);
        commandField.setOnEditorActionListener((v, actionId, event) -> {
            String txt = commandField.getText().toString();
            commandField.setText("");
            runLine(txt, prompt);
            return true;
        });
        LinearLayout.LayoutParams fieldLp = new LinearLayout.LayoutParams(0, -2, 1.0f);
        fieldLp.leftMargin = Ui.dp(this, 9.0f);
        inputRow.addView(commandField, fieldLp);
        LinearLayout.LayoutParams inputRowLp = new LinearLayout.LayoutParams(-1, -2);
        inputRowLp.topMargin = Ui.dp(this, 14.0f);
        panel.addView(inputRow, inputRowLp);

        LinearLayout quickRow = Ui.rowBox(this);
        quickRow.setPadding(0, Ui.dp(this, 10.0f), 0, 0);
        String[] quick = {"su", "exit", "id", "\u2191", "clear"};
        for (String cmd : quick) {
            Button btn = Ui.button(this, cmd);
            btn.setOnClickListener(v -> termPageQuick(cmd, commandField, prompt, v));
            LinearLayout.LayoutParams btnLp = new LinearLayout.LayoutParams(-2, -2);
            btnLp.rightMargin = Ui.dp(this, 8.0f);
            quickRow.addView(btn, btnLp);
        }
        box.addView(quickRow, wide());
        return box;
    }

    private void termPageQuick(String cmd, EditText commandField, TextView prompt, View v) {
        click(v);
        if ("\u2191".equals(cmd)) {
            if (!termHistory.isEmpty()) {
                termAt = Math.max(0, termAt - 1);
                commandField.setText(termHistory.get(termAt));
                commandField.setSelection(commandField.getText().length());
            }
        } else {
            runLine(cmd, prompt);
        }
    }

    private View toolPage(String id) {
        Tool found = null;
        for (Tool t : TOOLS) {
            if (t.id.equals(id)) {
                found = t;
            }
        }
        String label = found != null ? found.label : id;
        String desc = found != null ? found.desc : "";

        LinearLayout box = pageBox();
        LinearLayout headerRow = Ui.rowBox(this);
        Button back = Ui.button(this, "\u2039  Back");
        back.setOnClickListener(v -> {
            click(v);
            show("tools");
        });
        headerRow.addView(back);

        LinearLayout titleColumn = Ui.column(this);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(-2, -2, 1.0f);
        titleLp.leftMargin = Ui.dp(this, 16.0f);
        titleColumn.addView(Ui.title(this, label));
        if (!desc.isEmpty()) {
            titleColumn.addView(Ui.subtitle(this, desc));
        }
        headerRow.addView(titleColumn, titleLp);
        box.addView(headerRow, wide());

        LinearLayout body = Ui.column(this);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(body);
        LinearLayout.LayoutParams scrollLp = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        scrollLp.topMargin = Ui.dp(this, 16.0f);
        box.addView(scroll, scrollLp);

        switch (id) {
            case "files":
                filesTool(body, rooted ? "/" : "/sdcard/");
                break;
            case "procs":
                outputTool(body, "ps -A -o PID,RSS,NAME 2>/dev/null || ps", false);
                break;
            case "logs":
                outputTool(body, "logcat -d -v brief -t 300", true);
                break;
            case "device":
                deviceTool(body);
                break;
            case "freeze":
                freezeTool(body);
                break;
            case "onroot":
                onRootTool(body);
                break;
            case "hide":
                hideTool(body);
                break;
            case "tweaks":
                tweaksTool(body);
                break;
            case "pc":
                pcTool(body);
                break;
            case "history":
                historyTool(body);
                break;
            case "power":
                powerTool(body);
                break;
            default:
                body.addView(Ui.text(this, "Nothing here.", 0xd, Ui.FAINT));
                break;
        }
        return box;
    }

    private View toolsPage() {
        LinearLayout box = pageBox();
        box.addView(pageHead("Tools", "Headset controls, root hiding and bypasses."), wide());

        LinearLayout card = Ui.card(this);
        for (int i = 0; i < TOOLS.length; i++) {
            Tool tool = TOOLS[i];
            ImageView chevron = Ui.icon(this, R.drawable.ic_chevron, 0x12, Ui.FAINT);
            LinearLayout row = Ui.iconRow(this, tool.icon, tool.label, tool.desc, chevron);
            row.setOnClickListener(v -> toolsPageOpen(tool, v));
            Ui.ripple(row);
            card.addView(row, wide());
            if (i < TOOLS.length - 1) {
                addRule(card);
            }
        }
        ScrollView scroll = new ScrollView(this);
        scroll.addView(card);
        LinearLayout.LayoutParams scrollLp = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        scrollLp.topMargin = Ui.dp(this, 16.0f);
        box.addView(scroll, scrollLp);
        return box;
    }

    private void toolsPageOpen(Tool tool, View v) {
        click(v);
        show("tool:" + tool.id);
    }

    private void kzDivider() {
        View divider = new View(this);
        divider.setBackgroundColor(Ui.LINE2);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(Ui.dp(this, 1.0f), -1);
        int vMargin = Ui.dp(this, 6.0f);
        int hMargin = Ui.dp(this, 2.0f);
        lp.setMargins(hMargin, vMargin, hMargin, vMargin);
        nav.addView(divider, lp);
    }

    private void kzBuildNav() {
        addTab("home", "home", R.drawable.ic_home);
        addTab("tool:tweaks", "tweaks", R.drawable.ic_tweaks);
        addTab("term", "shell", R.drawable.ic_terminal);
        addTab("apps", "apps", R.drawable.ic_apps);
        kzDivider();
        addTab("tool:hide", "hiding", R.drawable.ic_hide);
        addTab("tools", "tools", R.drawable.ic_tools);
        addTab("tool:logs", "logs", R.drawable.ic_logs);
        addTab("tool:power", "power", R.drawable.ic_power);
    }

    private void kzSoundViews() {
        soundIcon = Ui.icon(this, R.drawable.ic_sound_on, 0x14, Ui.MUTED);
        soundLabel = Ui.text(this, "Sounds on", 0xe, Ui.MUTED);
    }

    private void tweakFailed(String label, String msg) {
        if (isFinishing() || isDestroyed()) {
            return;
        }
        if (msg == null || msg.isEmpty()) {
            msg = "The command did not finish.";
        }
        Ui.confirm(this, label + " failed", msg, "OK", null, null);
    }

    private static String tweakLine(Tweaks.Tweak tweak, Tweaks.Result result, boolean on) {
        String label = tweak.action ? tweak.label : tweak.label + (on ? " on" : " off");
        StringBuilder sb = new StringBuilder();
        sb.append(label);
        sb.append(result.ok ? ": done" : ": failed");
        if (!result.text.isEmpty()) {
            sb.append('\n').append(result.text);
        }
        return sb.toString();
    }

    private LinearLayout tweakRow(Tweaks.Tweak tweak, View trailing) {
        LinearLayout row = Ui.rowBox(this);
        int pH = Ui.dp(this, 10.0f);
        int pV = Ui.dp(this, 11.0f);
        row.setPadding(pH, pV, pH, pV);
        LinearLayout col = Ui.column(this);
        TextView label = Ui.text(this, tweak.label, 0xe, Ui.TEXT);
        label.setTypeface(Typeface.DEFAULT_BOLD);
        col.addView(label);
        TextView desc = Ui.text(this, tweak.desc.replace("\n", " "), 0xc, Ui.FAINT);
        desc.setLineSpacing(0, 1.1f);
        col.addView(desc);
        row.addView(col, new LinearLayout.LayoutParams(0, -2, 1.0f));
        LinearLayout.LayoutParams trailingLp = new LinearLayout.LayoutParams(-2, -2);
        trailingLp.leftMargin = Ui.dp(this, 10.0f);
        row.addView(trailing, trailingLp);
        return row;
    }

    private void tweaksTool(LinearLayout parent) {
        kzSoundRow(parent);
        TextView desc = Ui.text(this, "All 20 bypasses from Tiramisu. Every switch starts on and runs each time you take root, and the two Run buttons run at root too. Some changes last until the headset restarts; settings, controllers, USB and disabled packages stay until you switch them off. Internet Kill Switch starts off because it cuts all internet and Kaizoku's own ADB link.", 0xd, Ui.MUTED);
        desc.setLineSpacing(0, 1.15f);
        parent.addView(desc, wide());

        LinearLayout logPanel = Ui.codePanel(this);
        int p14 = Ui.dp(this, 14.0f);
        int p10 = Ui.dp(this, 10.0f);
        logPanel.setPadding(p14, p10, p14, p10);
        TextView log = Ui.mono(this, "Nothing ran yet.", 0xc, Ui.CODE_TEXT);
        log.setTextIsSelectable(true);
        logPanel.addView(log, wide());
        addTop(parent, logPanel, 0xc);

        String group = "";
        LinearLayout card = null;
        int countInGroup = 0;
        boolean firstGroup = true;
        for (Tweaks.Tweak tweak : Tweaks.ALL) {
            String g = tweak.group;
            if (!g.equals(group)) {
                group = g;
                TextView header = Ui.text(this, g, 0xd, Ui.LEAF);
                header.setTypeface(Typeface.DEFAULT_BOLD);
                LinearLayout.LayoutParams headerLp = wide();
                headerLp.topMargin = Ui.dp(this, firstGroup ? 16.0f : 20.0f);
                parent.addView(header, headerLp);
                firstGroup = false;
                card = Ui.card(this);
                addTop(parent, card, 6);
                countInGroup = 0;
            }
            if (countInGroup > 0) {
                addRule(card);
            }
            countInGroup++;
            LinearLayout finalCard = card;
            if (tweak.action) {
                Button run = Ui.button(this, "Run");
                run.setOnClickListener(v -> tweaksToolRunClick(run, log, tweak, v));
                LinearLayout row = tweakRow(tweak, run);
                row.setOnClickListener(v -> run.performClick());
                Ui.ripple(row);
                finalCard.addView(row, wide());
            } else {
                Ui.Switch sw = new Ui.Switch(this, Tweaks.isOn(policy, tweak));
                sw.setOnClickListener(v -> tweaksToolSwitchClick(sw, tweak, log, v));
                LinearLayout row = tweakRow(tweak, sw);
                row.setOnClickListener(v -> sw.performClick());
                Ui.ripple(row);
                finalCard.addView(row, wide());
            }
        }
    }

    private void tweaksToolRunClick(Button run, TextView log, Tweaks.Tweak tweak, View v) {
        click(v);
        if (!rooted) {
            toast("Take root first");
            return;
        }
        run.setEnabled(false);
        log.setText(tweak.label + ": running\u2026");
        io.execute(() -> tweaksToolRunBg(tweak, run, log));
    }

    private void tweaksToolRunBg(Tweaks.Tweak tweak, Button run, TextView log) {
        Tweaks.Result result = Tweaks.action(tweak.id);
        ui.post(() -> tweaksToolRunDone(run, log, tweak, result));
    }

    private void tweaksToolRunDone(Button run, TextView log, Tweaks.Tweak tweak, Tweaks.Result result) {
        run.setEnabled(true);
        log.setText(tweakLine(tweak, result, true));
        toast(tweak.label + (result.ok ? " done" : " failed"));
        policy.note("Bypass " + tweak.label + (result.ok ? ": done" : ": failed"));
        if (!result.ok) {
            tweakFailed(tweak.label, result.text);
        }
    }

    private void tweaksToolSwitchClick(Ui.Switch sw, Tweaks.Tweak tweak, TextView log, View v) {
        click(v);
        boolean on = !sw.isOn();
        sw.setOn(on);
        Tweaks.save(policy, tweak, on);
        if (!rooted) {
            toast(on ? "Saved. It turns on with root." : "Saved");
            return;
        }
        log.setText(tweak.label + (on ? ": turning on\u2026" : ": turning off\u2026"));
        io.execute(() -> tweaksToolSetBg(tweak, on, log));
    }

    private void tweaksToolSetBg(Tweaks.Tweak tweak, boolean on, TextView log) {
        Tweaks.Result result = Tweaks.set(tweak.id, on);
        ui.post(() -> tweaksToolSetDone(result, tweak, on, log));
    }

    private void tweaksToolSetDone(Tweaks.Result result, Tweaks.Tweak tweak, boolean on, TextView log) {
        if (result.ok) {
            policy.setTweakApplied(tweak.id, on);
        }
        log.setText(tweakLine(tweak, result, on));
        String state = result.ok ? (on ? " on" : " off") : " failed";
        toast(tweak.label + state);
        String note = "Bypass " + tweak.label + (on ? " on" : " off") + (result.ok ? "" : " (failed)");
        policy.note(note);
        if (!result.ok) {
            tweakFailed(tweak.label, result.text);
        }
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        policy = new Policy(this);
        Intent intent = getIntent();
        autoRootPending = intent != null && intent.getBooleanExtra("com.kaizo.lol.AUTOROOT", false);
        bootAsk = intent != null && intent.getBooleanExtra("com.kaizo.lol.BOOT", false);
        openVault();
    }

    @Override
    protected void onDestroy() {
        if (watcher != null) {
            unregisterReceiver(watcher);
            watcher = null;
        }
        ui.removeCallbacksAndMessages(null);
        Adb.stopPairingWatch();
        Vault.close();
        io.shutdownNow();
        icons.shutdownNow();
        super.onDestroy();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (mainStarted && policy != null && policy.rootMode() == 1) {
            autoRootPending = true;
            maybeAutoRoot();
        }
    }
}
