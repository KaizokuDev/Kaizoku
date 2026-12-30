package com.kaizo.lol;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;

import com.trinadhthatakula.wadb.Wadb;
import com.trinadhthatakula.wadb.WadbPairingResult;
import com.trinadhthatakula.wadb.WadbSession;
import com.trinadhthatakula.wadb.WadbShellResult;

import java.io.Closeable;
import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

import kotlin.Unit;

final class Adb {

    interface Watcher {
        void onConnected(boolean ok);
        void onConnectionPort(Integer port);
        void onLog(String line);
        void onPairingError(String msg);
        void onPairingPort(Integer port);
    }

    interface Done {
        void done(boolean ok, String msg);
    }

    private static final long CONNECT_RETRY_MS = 0x1f4;
    static final String DISPLAY_NAME = "Kaizoku";
    static final String IDENTITY = "groot";

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService NET = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "groot-adb");
        t.setDaemon(true);
        return t;
    });
    private static final AtomicInteger generation = new AtomicInteger();

    private static Context app;
    private static volatile boolean connecting;
    private static volatile Integer connectionPort;
    private static volatile boolean connectionWanted;
    private static Closeable connectionWatch;
    private static volatile Integer pairingPort;
    private static Closeable pairingWatch;
    private static volatile WadbSession session;
    private static volatile Watcher watcher;

    private Adb() {}

    static void close() {
        generation.incrementAndGet();
        stopPairingWatch();
        stopConnectionWatch();
        WadbSession s = session;
        session = null;
        closeQuietly(s);
    }

    private static void closeQuietly(Closeable c) {
        if (c == null) return;
        try {
            c.close();
        } catch (Exception e) {
        }
    }

    private static void connect(int port) {
        synchronized (Adb.class) {
            if (connecting || session != null) return;
            connecting = true;
        }
        int gen = generation.incrementAndGet();
        NET.execute(() -> connectWork(port, gen));
    }

    static boolean connected() {
        return session != null;
    }

    static boolean ensureConnected(long timeoutMs) {
        if (connected()) return true;
        if (!hasIdentity()) return false;
        startConnectionWatch();
        long end = System.currentTimeMillis() + timeoutMs;
        while (System.currentTimeMillis() < end) {
            if (connected()) return true;
            try {
                Thread.sleep(100);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
            }
        }
        return connected();
    }

    static void forgetIdentity() {
        NET.execute(() -> {
            try {
                Wadb.forgetIdentity("groot");
            } catch (Exception e) {
            }
        });
    }

    static boolean hasIdentity() {
        try {
            return Wadb.hasIdentity("groot");
        } catch (Exception e) {
            return false;
        }
    }

    static void init(Context ctx) {
        if (app == null) app = ctx.getApplicationContext();
    }

    private static void connectWork(int port, int gen) {
        boolean ok;
        try {
            WadbSession s = Wadb.connect(port, "groot", 0x2710);
            WadbShellResult r = s.shell("id -u", 0x1388);
            String uid = r.getStdout().trim();
            if (r.getExitCode() == 0 && uid.equals("2000") && gen == generation.get()) {
                session = s;
                ok = true;
                try {
                    log("ADB shell connected (uid " + uid + ", port " + port + ")");
                    postConnected(true);
                } catch (Exception e) {
                    log("ADB connect: " + message(e));
                }
            } else {
                closeQuietly(s);
                log("ADB shell test failed: " + uid);
                ok = false;
            }
        } catch (Exception e) {
            ok = false;
            log("ADB connect: " + message(e));
        }
        synchronized (Adb.class) {
            connecting = false;
        }
        if (!ok) retryConnect(port, gen);
    }

    private static String message(Throwable t) {
        String m = t.getMessage();
        if (m == null || m.isEmpty()) return t.getClass().getSimpleName();
        return m;
    }

    static void pair(int port, String code, Done cb) {
        NET.execute(() -> {
            try {
                WadbPairingResult r = Wadb.pair(port, code, "groot", "Kaizoku", 0x3a98);
                post(cb, true, "Paired (" + r.getDeviceGuid() + ")");
            } catch (Exception e) {
                post(cb, false, message(e));
            }
        });
    }

    static Integer pairingPort() {
        return pairingPort;
    }

    private static void post(Done d, boolean ok, String msg) {
        if (d == null) return;
        MAIN.post(() -> d.done(ok, msg));
    }

    private static void log(String line) {
        Watcher w = watcher;
        if (w == null) return;
        MAIN.post(() -> w.onLog(line));
    }

    private static void postConnected(boolean ok) {
        Watcher w = watcher;
        if (w == null) return;
        MAIN.post(() -> w.onConnected(ok));
    }

    private static void retryConnect(int port, int gen) {
        MAIN.postDelayed(() -> {
            if (connectionWanted && gen == generation.get() && session == null) connect(port);
        }, CONNECT_RETRY_MS);
    }

    static void setWatcher(Watcher w) {
        watcher = w;
    }

    static WadbShellResult shell(String cmd, int timeoutMs) throws IOException {
        WadbSession s = session;
        if (s == null) throw new IOException("ADB shell is not connected");
        try {
            return s.shell(cmd, timeoutMs);
        } catch (IOException e) {
            if (session == s) {
                session = null;
                closeQuietly(s);
                postConnected(false);
                Integer port = connectionPort;
                if (port != null && connectionWanted) retryConnect(port, generation.get());
            }
            throw e;
        }
    }

    static void startConnectionWatch() {
        if (app == null || !supported()) return;
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(Adb::startConnectionWatch);
            return;
        }
        stopConnectionWatch();
        connectionWanted = true;
        try {
            connectionWatch = Wadb.discoverConnectionPort(app,
                    port -> {
                        connectionPort = port;
                        Watcher w = watcher;
                        if (w != null) w.onConnectionPort(port);
                        if (port != null) connect(port.intValue());
                        return Unit.INSTANCE;
                    },
                    e -> {
                        log("Connection discovery: " + message(e));
                        MAIN.post(Adb::connectionWatchLost);
                        return Unit.INSTANCE;
                    });
        } catch (Exception e) {
            log("Connection discovery could not start: " + message(e));
            connectionWatch = null;
            MAIN.postDelayed(Adb::restartConnectionWatchIfWanted, CONNECT_RETRY_MS);
        }
    }

    private static void connectionWatchLost() {
        if (!connectionWanted) return;
        connectionWatch = null;
        MAIN.postDelayed(Adb::restartConnectionWatchIfWanted, CONNECT_RETRY_MS);
    }

    private static void restartConnectionWatchIfWanted() {
        if (connectionWanted && connectionWatch == null) startConnectionWatch();
    }

    static void startPairingWatch() {
        if (app == null || !supported()) return;
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(Adb::startPairingWatch);
            return;
        }
        stopPairingWatch();
        try {
            pairingWatch = Wadb.discoverPairingPort(app,
                    port -> {
                        pairingPort = port;
                        Watcher w = watcher;
                        if (w != null) w.onPairingPort(port);
                        return Unit.INSTANCE;
                    },
                    e -> {
                        pairingPort = null;
                        String msg = message(e);
                        log("Pairing discovery: " + msg);
                        Watcher w = watcher;
                        if (w != null) MAIN.post(() -> w.onPairingError(msg));
                        return Unit.INSTANCE;
                    });
        } catch (Exception e) {
            String msg = message(e);
            log("Pairing discovery could not start: " + msg);
            Watcher w = watcher;
            if (w != null) MAIN.post(() -> w.onPairingError(msg));
        }
    }

    static void stopConnectionWatch() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(Adb::stopConnectionWatch);
            return;
        }
        connectionWanted = false;
        generation.incrementAndGet();
        closeQuietly(connectionWatch);
        connectionWatch = null;
    }

    static void stopPairingWatch() {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(Adb::stopPairingWatch);
            return;
        }
        closeQuietly(pairingWatch);
        pairingWatch = null;
        pairingPort = null;
    }

    static boolean supported() {
        return Wadb.isSupported();
    }
}
