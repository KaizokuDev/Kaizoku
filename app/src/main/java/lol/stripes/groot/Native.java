package lol.stripes.groot;

public final class Native {

    static {
        System.loadLibrary("groot_core");
        System.loadLibrary("groot_jni");
    }

    private Native() {}

    public static native boolean pairingCodeOk(String code);

    public static native String shellRun(boolean asRoot, String cmd, boolean rooted);
}
