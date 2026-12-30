.class final Lcom/kaizo/lol/Tweaks;
.super Ljava/lang/Object;
.source "Tweaks.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/kaizo/lol/Tweaks$Tweak;,
        Lcom/kaizo/lol/Tweaks$Result;
    }
.end annotation


# static fields
.field private static lastWriteLog:Ljava/lang/String;

.field static final ALL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/kaizo/lol/Tweaks$Tweak;",
            ">;"
        }
    .end annotation
.end field

.field static final NO_META:Ljava/lang/String; = "/data/local/tmp/.sx7k/nometa.sh"

.field static final NO_META_SCRIPT:Ljava/lang/String; = "#!/system/bin/sh\n# No Meta: disables Meta telemetry/updater packages, bind-mounts blockers over\n# the updater APKs and telemetry daemons, and enforces OTA-disabling settings\n# until stopped with --stop.\nRUNFILE=/dev/.nometa_running\nPIDFILE=/dev/.nometa.pid\nEMPTYRC=/dev/.nometa_empty.rc\n\nPKGS=\"\ncom.oculus.updater\ncom.oculus.nux.ota\ncom.oculus.ovrmonitormetricsservice\ncom.oculus.devicecheckinservice\ncom.oculus.bugreportuploader\ncom.oculus.bugreportservice\ncom.meta.federatedcomputing.oculus\ncom.oculus.q4b.mdm\ncom.oculus.q4bservice\ncom.oculus.companion.server\ncom.oculus.panelapp.devicepairing\n\"\n\nPROTECTED_APKS=\"\n/system_ext/priv-app/OSUpdater/OSUpdater.apk\n/product/priv-app/Q4BService/Q4BService.apk\n/system_ext/priv-app/CompanionServer/CompanionServer.apk\n\"\n\nTELEMETRY_BINS=\"\n/system_ext/bin/telemetry\n/system_ext/bin/crashtelemetry\n/system_ext/bin/wifitelemetry\n\"\n\nTELEMETRY_RCS=\"\n/system_ext/etc/init/telemetry.rc\n/system_ext/etc/init/crashtelemetry.rc\n/system_ext/etc/init/wifitelemetry.rc\n/system_ext/etc/init/vendor.oculus.hardware.telemetry@1.0-service.rc\n\"\n\nBUSYBOX=\"\"\n\npick_busybox() {\n  if [ -x /data/adb/ksu/bin/busybox ]; then\n    BUSYBOX=/data/adb/ksu/bin/busybox\n  elif command -v busybox >/dev/null 2>&1; then\n    BUSYBOX=busybox\n  else\n    BUSYBOX=\"\"\n  fi\n}\n\nmounted_path() {\n  grep -qF \" $1 \" /proc/mounts 2>/dev/null\n}\n\nbind_true() {\n  target=\"$1\"\n  [ -f \"$target\" ] || return 0\n  mounted_path \"$target\" && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" mount -o bind /system/bin/true \"$target\" 2>/dev/null && return 0\n  fi\n  mount -o bind /system/bin/true \"$target\" 2>/dev/null\n}\n\nbind_empty() {\n  target=\"$1\"\n  [ -f \"$target\" ] || return 0\n  mounted_path \"$target\" && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" mount -o bind \"$EMPTYRC\" \"$target\" 2>/dev/null && return 0\n  fi\n  mount -o bind \"$EMPTYRC\" \"$target\" 2>/dev/null\n}\n\nunmount_path() {\n  target=\"$1\"\n  [ -n \"$target\" ] || return 0\n  umount \"$target\" 2>/dev/null && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" umount \"$target\" 2>/dev/null && return 0\n  fi\n  umount -l \"$target\" 2>/dev/null || true\n}\n\nread_pidfile() {\n  [ -f \"$PIDFILE\" ] || return 1\n  p=$(tr -cd \'0-9\' < \"$PIDFILE\" 2>/dev/null)\n  [ -n \"$p\" ] || return 1\n  echo \"$p\"\n}\n\npid_is_loop() {\n  p=\"$1\"\n  case \"$p\" in \'\'|*[!0-9]*) return 1 ;; esac\n  kill -0 \"$p\" 2>/dev/null || return 1\n  tr \'\\0\' \' \' < \"/proc/$p/cmdline\" 2>/dev/null | grep -q \'nometa\\.sh\'\n}\n\nfind_loops() {\n  seen=\"\"\n  if [ -f \"$PIDFILE\" ]; then\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"$p\"\n      seen=\" $p \"\n    fi\n  fi\n  if command -v pgrep >/dev/null 2>&1; then\n    for p in $(pgrep -f \'[n]ometa\\.sh --loop\' 2>/dev/null); do\n      case \"$seen\" in *\" $p \"*) continue ;; esac\n      pid_is_loop \"$p\" || continue\n      echo \"$p\"\n      seen=\"$seen$p \"\n    done\n  fi\n}\n\ndisable_all() {\n  pick_busybox\n  : > \"$EMPTYRC\" 2>/dev/null\n\n  for apk in $PROTECTED_APKS; do\n    bind_true \"$apk\"\n  done\n  for bin in $TELEMETRY_BINS; do\n    bind_true \"$bin\"\n  done\n  for rc in $TELEMETRY_RCS; do\n    bind_empty \"$rc\"\n  done\n\n  for pkg in $PKGS; do\n    pkill -f \"$pkg\" 2>/dev/null\n    am force-stop \"$pkg\" 2>/dev/null\n  done\n  for bin in $TELEMETRY_BINS; do\n    pkill -f \"$bin\" 2>/dev/null\n  done\n  pkill -f \"vendor.oculus.hardware.telemetry\" 2>/dev/null\n  setprop ctl.stop telemetry 2>/dev/null\n  setprop ctl.stop crashtelemetry 2>/dev/null\n  setprop ctl.stop wifitelemetry 2>/dev/null\n  setprop ctl.stop oculus-hardware-telemetry-1-0 2>/dev/null\n\n  for pkg in $PKGS; do\n    if pm path \"$pkg\" >/dev/null 2>&1; then\n      pm disable-user --user 0 \"$pkg\" >/dev/null 2>&1\n    fi\n  done\n\n  settings put global ota_update_server_url http://127.0.0.1/ 2>/dev/null\n  settings put global ota_download_url http://127.0.0.1/ 2>/dev/null\n  oculuspreferences --setc auto_up_defer_time_ms 999999999999 2>/dev/null\n  oculuspreferences --setc app_auto_updates_enabled 0 2>/dev/null\n  oculuspreferences --setc update_before_shutdown_enabled 0 2>/dev/null\n  update_engine_client --cancel 2>/dev/null\n  update_engine_client --reset_status 2>/dev/null\n}\n\nrestore_all() {\n  pick_busybox\n  for apk in $PROTECTED_APKS; do\n    unmount_path \"$apk\"\n  done\n  for bin in $TELEMETRY_BINS; do\n    unmount_path \"$bin\"\n  done\n  for rc in $TELEMETRY_RCS; do\n    unmount_path \"$rc\"\n  done\n  rm -f \"$EMPTYRC\" 2>/dev/null\n\n  settings delete global ota_update_server_url 2>/dev/null\n  settings delete global ota_download_url 2>/dev/null\n  oculuspreferences --setc auto_up_defer_time_ms 0 2>/dev/null\n  oculuspreferences --setc app_auto_updates_enabled 1 2>/dev/null\n  oculuspreferences --setc update_before_shutdown_enabled 1 2>/dev/null\n\n  for pkg in $PKGS; do\n    pm enable --user 0 \"$pkg\" >/dev/null 2>&1 || pm enable \"$pkg\" >/dev/null 2>&1\n  done\n\n  setprop ctl.start telemetry 2>/dev/null\n  setprop ctl.start crashtelemetry 2>/dev/null\n  setprop ctl.start wifitelemetry 2>/dev/null\n  setprop ctl.start oculus-hardware-telemetry-1-0 2>/dev/null\n  update_engine_client --reset_status 2>/dev/null\n}\n\nstart_loop() {\n  for p in $(find_loops); do\n    echo \"nometa already running (pid $p)\"\n    return 0\n  done\n  if [ \"$(id -u 2>/dev/null)\" != \"0\" ]; then\n    echo \"nometa needs root\" >&2\n    return 1\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  if command -v setsid >/dev/null 2>&1; then\n    setsid sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  elif command -v nohup >/dev/null 2>&1; then\n    nohup sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  else\n    sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  fi\n  i=0\n  while [ \"$i\" -lt 20 ]; do\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"nometa started (pid $p)\"\n      return 0\n    fi\n    sleep 0.1 2>/dev/null || sleep 1\n    i=$((i + 1))\n  done\n  echo \"nometa loop did not start\" >&2\n  return 1\n}\n\nstop_loop() {\n  for p in $(find_loops); do\n    kill -TERM \"$p\" 2>/dev/null\n  done\n  sleep 0.2 2>/dev/null || true\n  pids=$(find_loops)\n  for p in $pids; do\n    pkill -9 -P \"$p\" 2>/dev/null\n    kill -9 \"$p\" 2>/dev/null\n  done\n  if command -v pkill >/dev/null 2>&1; then\n    pkill -9 -f \'[n]ometa\\.sh --loop\' 2>/dev/null\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  restore_all\n  echo \"nometa stopped\"\n  return 0\n}\n\nloop_main() {\n  existing=$(read_pidfile)\n  if [ -n \"$existing\" ] && [ \"$existing\" != \"$$\" ] && pid_is_loop \"$existing\"; then\n    exit 0\n  fi\n  echo $$ > \"$PIDFILE\"\n  touch \"$RUNFILE\"\n  trap \'rm -f \"$RUNFILE\" \"$PIDFILE\"; exit 0\' TERM INT HUP\n\n  i=0\n  while [ \"$i\" -lt 13 ]; do\n    disable_all\n    if ! pm path com.oculus.updater >/dev/null 2>&1 \\\n       || [ \"$(pm list packages -d 2>/dev/null | grep -c com.oculus.updater)\" -ge 1 ] \\\n       || mounted_path /system_ext/priv-app/OSUpdater/OSUpdater.apk; then\n      break\n    fi\n    i=$((i + 1))\n    sleep 10\n  done\n\n  while true; do\n    sleep 300\n    disable_all\n  done\n}\n\ncase \"$1\" in\n  --loop)\n    loop_main\n    exit 0\n    ;;\n  --stop)\n    stop_loop\n    exit $?\n    ;;\n  --status)\n    p=\"\"\n    for x in $(find_loops); do\n      p=\"$x\"\n      break\n    done\n    if [ -n \"$p\" ]; then\n      echo \"running (pid $p)\"\n      exit 0\n    fi\n    echo \"stopped\"\n    exit 1\n    ;;\n  \"\"|--start)\n    start_loop\n    exit $?\n    ;;\n  *)\n    echo \"usage: $0 [--start|--stop|--status]\" >&2\n    exit 2\n    ;;\nesac\n"

.field static final RAINBOW:Ljava/lang/String; = "/data/local/tmp/.sx7k/rainbow.sh"

.field static final RAINBOW_SCRIPT:Ljava/lang/String; = "#!/system/bin/sh\n# Rainbow LED: smoothly cycles the status LED RGB channels. --stop kills the\n# loop and restores the LED triggers and brightness captured when it started.\nRUNFILE=/dev/.rainbowled_running\nPIDFILE=/dev/.rainbowled.pid\nORIGDIR=/dev/.rainbowled_orig\nCHANNELS=\"red green blue\"\nSTEP=6\nTICK=0.05\n\nled_dir() {\n  for d in \"/sys/class/leds/$1\" \"/sys/class/leds/led:$1\" \"/sys/class/leds/led:$1-color\"; do\n    if [ -d \"$d\" ]; then\n      echo \"$d\"\n      return 0\n    fi\n  done\n  return 1\n}\n\nread_pidfile() {\n  [ -f \"$PIDFILE\" ] || return 1\n  p=$(tr -cd \'0-9\' < \"$PIDFILE\" 2>/dev/null)\n  [ -n \"$p\" ] || return 1\n  echo \"$p\"\n}\n\npid_is_loop() {\n  p=\"$1\"\n  case \"$p\" in \'\'|*[!0-9]*) return 1 ;; esac\n  kill -0 \"$p\" 2>/dev/null || return 1\n  tr \'\\0\' \' \' < \"/proc/$p/cmdline\" 2>/dev/null | grep -q \'rainbow\\.sh\'\n}\n\nfind_loops() {\n  seen=\"\"\n  if [ -f \"$PIDFILE\" ]; then\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"$p\"\n      seen=\" $p \"\n    fi\n  fi\n  if command -v pgrep >/dev/null 2>&1; then\n    for p in $(pgrep -f \'[r]ainbow\\.sh --loop\' 2>/dev/null); do\n      case \"$seen\" in *\" $p \"*) continue ;; esac\n      pid_is_loop \"$p\" || continue\n      echo \"$p\"\n      seen=\"$seen$p \"\n    done\n  fi\n}\n\nhue_to_rgb() {\n  h=$1\n  i=$(( (h / 60) % 6 ))\n  f=$(( h * 1000 / 60 - i * 1000 ))\n  q=$(( 1000 - f ))\n  case $i in\n    0) R=1000; G=$f;   B=0 ;;\n    1) R=$q;   G=1000; B=0 ;;\n    2) R=0;    G=1000; B=$f ;;\n    3) R=0;    G=$q;   B=1000 ;;\n    4) R=$f;   G=0;    B=1000 ;;\n    5) R=1000; G=0;    B=$q ;;\n  esac\n}\n\nsave_orig() {\n  mkdir -p \"$ORIGDIR\" 2>/dev/null || return 1\n  for ch in $CHANNELS; do\n    d=$(led_dir \"$ch\") || continue\n    if [ ! -f \"$ORIGDIR/$ch.trigger\" ]; then\n      raw=$(cat \"$d/trigger\" 2>/dev/null)\n      active=$(printf \'%s\\n\' \"$raw\" | tr \' \' \'\\n\' | sed -n \'s/^\\[\\(.*\\)\\]$/\\1/p\' | head -n 1)\n      if [ -z \"$active\" ]; then\n        active=$(printf \'%s\' \"$raw\" | tr \' \' \'\\n\' | head -n 1)\n      fi\n      [ -n \"$active\" ] || active=none\n      printf \'%s\\n\' \"$active\" > \"$ORIGDIR/$ch.trigger\"\n    fi\n    if [ ! -f \"$ORIGDIR/$ch.brightness\" ]; then\n      cat \"$d/brightness\" 2>/dev/null > \"$ORIGDIR/$ch.brightness\"\n    fi\n  done\n  return 0\n}\n\nrestore_leds() {\n  ACCENT_R=150\n  ACCENT_G=0\n  ACCENT_B=255\n  for ch in $CHANNELS; do\n    d=$(led_dir \"$ch\") || continue\n    max=255\n    v=$(cat \"$d/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) max=$v ;; esac\n    case \"$ch\" in\n      red)   val=$(( ACCENT_R * max / 255 )) ;;\n      green) val=$(( ACCENT_G * max / 255 )) ;;\n      blue)  val=$(( ACCENT_B * max / 255 )) ;;\n    esac\n    echo none > \"$d/trigger\" 2>/dev/null\n    echo \"$val\" > \"$d/brightness\" 2>/dev/null\n  done\n  rm -rf \"$ORIGDIR\" 2>/dev/null\n  rm -f \"$RUNFILE\" \"$PIDFILE\" 2>/dev/null\n}\n\nstart_loop() {\n  for p in $(find_loops); do\n    echo \"rainbow already running (pid $p)\"\n    return 0\n  done\n  if [ \"$(id -u 2>/dev/null)\" != \"0\" ]; then\n    echo \"rainbow needs root\" >&2\n    return 1\n  fi\n  have=0\n  for ch in $CHANNELS; do\n    if led_dir \"$ch\" >/dev/null 2>&1; then\n      have=1\n    fi\n  done\n  if [ \"$have\" -ne 1 ]; then\n    echo \"no status LED channels found under /sys/class/leds\" >&2\n    return 1\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  if command -v setsid >/dev/null 2>&1; then\n    setsid sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  elif command -v nohup >/dev/null 2>&1; then\n    nohup sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  else\n    sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  fi\n  i=0\n  while [ \"$i\" -lt 20 ]; do\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"rainbow started (pid $p)\"\n      return 0\n    fi\n    sleep 0.1 2>/dev/null || sleep 1\n    i=$((i + 1))\n  done\n  echo \"rainbow loop did not start\" >&2\n  return 1\n}\n\nstop_loop() {\n  for p in $(find_loops); do\n    kill -TERM \"$p\" 2>/dev/null\n  done\n  sleep 0.2 2>/dev/null || true\n  pids=$(find_loops)\n  for p in $pids; do\n    pkill -9 -P \"$p\" 2>/dev/null\n    kill -9 \"$p\" 2>/dev/null\n  done\n  if command -v pkill >/dev/null 2>&1; then\n    pkill -9 -f \'[r]ainbow\\.sh --loop\' 2>/dev/null\n  fi\n  sleep 0.2 2>/dev/null || true\n  restore_leds\n  left=$(find_loops)\n  if [ -n \"$left\" ]; then\n    echo \"rainbow still running (pid $left)\" >&2\n    return 1\n  fi\n  echo \"rainbow stopped\"\n  return 0\n}\n\nloop_main() {\n  existing=$(read_pidfile)\n  if [ -n \"$existing\" ] && [ \"$existing\" != \"$$\" ] && pid_is_loop \"$existing\"; then\n    exit 0\n  fi\n  echo $$ > \"$PIDFILE\"\n  touch \"$RUNFILE\"\n  trap \'rm -f \"$RUNFILE\" \"$PIDFILE\"; exit 0\' TERM INT HUP\n\n  save_orig\n\n  RED_DIR=$(led_dir red)\n  GREEN_DIR=$(led_dir green)\n  BLUE_DIR=$(led_dir blue)\n\n  RED_MAX=255\n  GREEN_MAX=255\n  BLUE_MAX=255\n  if [ -n \"$RED_DIR\" ]; then\n    v=$(cat \"$RED_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) RED_MAX=$v ;; esac\n    echo none > \"$RED_DIR/trigger\" 2>/dev/null\n  fi\n  if [ -n \"$GREEN_DIR\" ]; then\n    v=$(cat \"$GREEN_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) GREEN_MAX=$v ;; esac\n    echo none > \"$GREEN_DIR/trigger\" 2>/dev/null\n  fi\n  if [ -n \"$BLUE_DIR\" ]; then\n    v=$(cat \"$BLUE_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) BLUE_MAX=$v ;; esac\n    echo none > \"$BLUE_DIR/trigger\" 2>/dev/null\n  fi\n\n  HUE=0\n  while true; do\n    hue_to_rgb $HUE\n    if [ -n \"$RED_DIR\" ]; then\n      echo $(( R * RED_MAX / 1000 )) > \"$RED_DIR/brightness\" 2>/dev/null\n    fi\n    if [ -n \"$GREEN_DIR\" ]; then\n      echo $(( G * GREEN_MAX / 1000 )) > \"$GREEN_DIR/brightness\" 2>/dev/null\n    fi\n    if [ -n \"$BLUE_DIR\" ]; then\n      echo $(( B * BLUE_MAX / 1000 )) > \"$BLUE_DIR/brightness\" 2>/dev/null\n    fi\n    HUE=$(( (HUE + STEP) % 360 ))\n    sleep \"$TICK\" 2>/dev/null || sleep 1\n  done\n}\n\ncase \"$1\" in\n  --loop)\n    loop_main\n    exit 0\n    ;;\n  --stop)\n    stop_loop\n    exit $?\n    ;;\n  --status)\n    p=\"\"\n    for x in $(find_loops); do\n      p=\"$x\"\n      break\n    done\n    if [ -n \"$p\" ]; then\n      echo \"running (pid $p)\"\n      exit 0\n    fi\n    echo \"stopped\"\n    exit 1\n    ;;\n  \"\"|--start)\n    start_loop\n    exit $?\n    ;;\n  *)\n    echo \"usage: $0 [--start|--stop|--status]\" >&2\n    exit 2\n    ;;\nesac\n"

.field static final WIFI_AUTO:Ljava/lang/String; = "setprop persist.adb.tcp.port 5555"


# direct methods
.method static constructor <clinit>()V
    .locals 22

    .line 255
    const/16 v0, 0x14

    new-array v0, v0, [Lcom/kaizo/lol/Tweaks$Tweak;

    new-instance v11, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v9, "if [ -f /data/local/tmp/.sx7k/nometa.sh ]; then sh /data/local/tmp/.sx7k/nometa.sh --stop; else pkill -9 -f \'[n]ometa.sh\' 2>/dev/null; rm -f /dev/.nometa_running /dev/.nometa.pid /dev/.nometa_empty.rc; for m in /system_ext/priv-app/OSUpdater/OSUpdater.apk /product/priv-app/Q4BService/Q4BService.apk /system_ext/priv-app/CompanionServer/CompanionServer.apk /system_ext/bin/telemetry /system_ext/bin/crashtelemetry /system_ext/bin/wifitelemetry /system_ext/etc/init/telemetry.rc /system_ext/etc/init/crashtelemetry.rc /system_ext/etc/init/wifitelemetry.rc /system_ext/etc/init/vendor.oculus.hardware.telemetry@1.0-service.rc; do umount \"$m\" 2>/dev/null || umount -l \"$m\" 2>/dev/null; done; settings delete global ota_update_server_url 2>/dev/null; settings delete global ota_download_url 2>/dev/null; oculuspreferences --setc app_auto_updates_enabled 1 2>/dev/null; oculuspreferences --setc update_before_shutdown_enabled 1 2>/dev/null; oculuspreferences --setc auto_up_defer_time_ms 0 2>/dev/null; for pkg in com.oculus.updater com.oculus.nux.ota com.oculus.ovrmonitormetricsservice com.oculus.devicecheckinservice com.oculus.bugreportuploader com.oculus.bugreportservice com.meta.federatedcomputing.oculus com.oculus.q4b.mdm com.oculus.q4bservice com.oculus.companion.server com.oculus.panelapp.devicepairing; do pm enable --user 0 \"$pkg\" 2>/dev/null || pm enable \"$pkg\" 2>/dev/null; done; fi; true"

    const/4 v10, 0x0

    const-string v2, "no_meta"

    const-string v3, "No Meta"

    const-string v4, "Disables Meta metrics, bug-report and ads-ID packages and stops every telemetry daemon"

    const-string v5, "System \u00b7 Privacy"

    const/4 v6, 0x0

    const/4 v7, 0x1

    const-string v8, "sh /data/local/tmp/.sx7k/nometa.sh"

    move-object v1, v11

    invoke-direct/range {v1 .. v10}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    aput-object v11, v0, v1

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v20, "settings put global captive_portal_detection_enabled 1; settings put global captive_portal_mode 1"

    const/16 v21, 0x0

    const-string v13, "captive_portal"

    const-string v14, "Disable Captive Portal"

    const-string v15, "Stops Quest from blocking WiFi networks without internet access, allowing auto-connection to any network"

    const-string v16, "System \u00b7 Privacy"

    const/16 v17, 0x0

    const/16 v18, 0x1

    const-string v19, "settings put global captive_portal_detection_enabled 0; settings put global captive_portal_mode 0"

    move-object v12, v1

    invoke-direct/range {v12 .. v21}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "RP=/debug_ramdisk/resetprop; [ -x \"$RP\" ] || RP=/data/adb/kumper/resetprop; if [ ! -x \"$RP\" ]; then RP=/data/local/tmp/.sx7k/resetprop; mkdir -p /data/local/tmp/.sx7k 2>/dev/null; ln -sf /debug_ramdisk/kumper64 \"$RP\" 2>/dev/null || ln -sf /data/adb/kumper/kumper64 \"$RP\"; fi; \"$RP\" ro.build.type user"

    const/4 v12, 0x0

    const-string v4, "spoof_build"

    const-string v5, "Spoof Build Type"

    const-string v6, "Spoofs build type. Userdebug can enable features such as Dogfood or ShellDebug. Some features need a restart"

    const-string v7, "System \u00b7 Care"

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v10, "RP=/debug_ramdisk/resetprop; [ -x \"$RP\" ] || RP=/data/adb/kumper/resetprop; if [ ! -x \"$RP\" ]; then RP=/data/local/tmp/.sx7k/resetprop; mkdir -p /data/local/tmp/.sx7k 2>/dev/null; ln -sf /debug_ramdisk/kumper64 \"$RP\" 2>/dev/null || ln -sf /data/adb/kumper/kumper64 \"$RP\"; fi; \"$RP\" ro.build.type userdebug"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "blockdev --setrw /dev/block/bootdevice/by-name/persist"

    const-string v4, "protect_persist"

    const-string v5, "Protect Persist"

    const-string v6, "Locks the persist partition to read-only\nBackup is stored at /sdcard"

    const-string v7, "System \u00b7 Care"

    const-string v10, "dd if=/dev/block/bootdevice/by-name/persist of=/sdcard/persist-backup.img bs=4M; blockdev --setro /dev/block/bootdevice/by-name/persist"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const/4 v11, 0x0

    const-string v12, "rm -rf /data/adb/tiramisu/services"

    const-string v4, "cleanup"

    const-string v5, "Services Patcher Cleanup"

    const-string v6, "Removes Tiramisu\'s services patcher leftovers at /data/adb/tiramisu/services/"

    const-string v7, "System \u00b7 Care"

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "if [ -f /data/local/tmp/.sx7k/rainbow.sh ]; then sh /data/local/tmp/.sx7k/rainbow.sh --stop; else pkill -9 -f \'[r]ainbow.sh\' 2>/dev/null; rm -f /dev/.rainbowled_running /dev/.rainbowled.pid; rm -rf /dev/.rainbowled_orig /dev/.rainbowled_orig_* 2>/dev/null; for c in red green blue; do m=255; v=$(cat /sys/class/leds/$c/max_brightness 2>/dev/null); case \"$v\" in \'\'|*[!0-9]*) : ;; *) m=$v ;; esac; case \"$c\" in red) a=150 ;; green) a=0 ;; blue) a=255 ;; esac; echo none > /sys/class/leds/$c/trigger 2>/dev/null; echo $(( a * m / 255 )) > /sys/class/leds/$c/brightness 2>/dev/null; done; fi; true"

    const/4 v12, 0x0

    const-string v4, "rainbow_led"

    const-string v5, "Rainbow LED"

    const-string v6, "Smoothly cycles the status LED through the full hue spectrum; turns on again each time root is taken"

    const-string v7, "System \u00b7 LED"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v10, "sh /data/local/tmp/.sx7k/rainbow.sh"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x5

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.forcePanelGeometry 0"

    const-string v4, "panel_scaling"

    const-string v5, "Fixed Panel Scaling"

    const-string v6, "Makes panels change size with distance"

    const-string v7, "Home \u00b7 Panels"

    const-string v10, "setprop debug.oculus.forcePanelGeometry 1"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x6

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.panels_limit 3"

    const-string v4, "infinite_panels"

    const-string v5, "Infinite Floating Panels"

    const-string v6, "Enables infinite floating panels"

    const-string v7, "Home \u00b7 Panels"

    const-string v10, "setprop debug.oculus.panels_limit 0"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x7

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.navigator_fog 0"

    const-string v4, "navigator_fog"

    const-string v5, "Navigator Fog"

    const-string v6, "Enables the fog effect in the navigator background"

    const-string v7, "Home \u00b7 Panels"

    const-string v10, "setprop debug.oculus.navigator_fog 1"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x8

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.teleport 0"

    const-string v4, "teleport"

    const-string v5, "Teleport Anywhere"

    const-string v6, "Teleport anywhere in the home environment"

    const-string v7, "Home \u00b7 Panels"

    const-string v10, "setprop debug.oculus.teleport 1"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x9

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.navigatorUI navigator"

    const-string v4, "ui_switching"

    const-string v5, "UI Switching"

    const-string v6, "Switches between Navigator and Dock without rebooting"

    const-string v7, "Home \u00b7 Panels"

    const-string v10, "setprop debug.oculus.navigatorUI dock"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xa

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const/4 v11, 0x0

    const-string v12, "pm list packages -d | grep -iE \'environ|quark|home\' | cut -d: -f2 | xargs -r -n1 pm install-existing --user 0"

    const-string v4, "home_installer"

    const-string v5, "Home Installer"

    const-string v6, "Installs the missing home environments (for devices without them, or that logged in with Private Quest). The build is matched to your OS version"

    const-string v7, "Home \u00b7 Environments"

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xb

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "am broadcast -a com.oculus.vrpowermanager.prox_open"

    const/4 v12, 0x0

    const-string v4, "proximity"

    const-string v5, "Disable Proximity Sensor"

    const-string v6, "Prevents the headset from waking or sleeping automatically"

    const-string v7, "Input \u00b7 Sensors"

    const/4 v8, 0x0

    const/4 v9, 0x1

    const-string v10, "am broadcast -a com.oculus.vrpowermanager.prox_close"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xc

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop debug.oculus.guardian_pause 0"

    const-string v4, "guardian"

    const-string v5, "Disable Guardian"

    const-string v6, "Pauses the guardian boundary system"

    const-string v7, "Input \u00b7 Sensors"

    const-string v10, "setprop debug.oculus.guardian_pause 1"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xd

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "oculuspreferences --set multimodal_hands_and_controllers_enabled 0"

    const-string v4, "gamepad"

    const-string v5, "Enable Gamepad Mode"

    const-string v6, "Unlocks Xbox Gamepad option in Meta settings\nComplete the tutorial in Meta Settings before messing with whitelist in UX Patcher"

    const-string v7, "Input \u00b7 Controllers"

    const-string v10, "oculuspreferences --set multimodal_hands_and_controllers_enabled 2"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xe

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "oculuspreferences --set multimodal_hands_and_controllers_enabled 0"

    const-string v4, "multimodal"

    const-string v5, "Simultaneous Hands & Controllers"

    const-string v6, "Enables using hand tracking and controllers at the same time"

    const-string v7, "Input \u00b7 Controllers"

    const-string v10, "oculuspreferences --set multimodal_hands_and_controllers_enabled 2"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0xf

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "oculuspreferences --set controller_requirement_enabled 1"

    const-string v4, "controller_req"

    const-string v5, "No Controller Requirement"

    const-string v6, "Disables need for controllers when launching VR Games"

    const-string v7, "Input \u00b7 Controllers"

    const-string v10, "oculuspreferences --set controller_requirement_enabled 0"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x10

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop persist.adb.tcp.port -1\nif command -v setsid >/dev/null 2>&1; then\n  setsid sh -c \'sleep 1; stop adbd; sleep 1; start adbd\' </dev/null >/dev/null 2>&1 &\nelif command -v nohup >/dev/null 2>&1; then\n  nohup sh -c \'sleep 1; stop adbd; sleep 1; start adbd\' </dev/null >/dev/null 2>&1 &\nelse\n  ( sleep 1; stop adbd; sleep 1; start adbd ) </dev/null >/dev/null 2>&1 &\nfi"

    const-string v4, "wifi_adb"

    const-string v5, "Wireless ADB"

    const-string v6, "Enables connecting to ADB over Wi-Fi. Restarts adbd, so Kaizoku\'s ADB link drops for a moment. At root the port is set for the next headset restart"

    const-string v7, "Network \u00b7 ADB & USB"

    const-string v10, "setprop persist.adb.tcp.port 5555\nif command -v setsid >/dev/null 2>&1; then\n  setsid sh -c \'sleep 1; stop adbd; sleep 1; start adbd\' </dev/null >/dev/null 2>&1 &\nelif command -v nohup >/dev/null 2>&1; then\n  nohup sh -c \'sleep 1; stop adbd; sleep 1; start adbd\' </dev/null >/dev/null 2>&1 &\nelse\n  ( sleep 1; stop adbd; sleep 1; start adbd ) </dev/null >/dev/null 2>&1 &\nfi"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x11

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "setprop persist.sys.usb.config adb"

    const-string v4, "usb_interceptor"

    const-string v5, "USB Interceptor"

    const-string v6, "Automatically enables MTP when USB is connected"

    const-string v7, "Network \u00b7 ADB & USB"

    const-string v10, "setprop persist.sys.usb.config mtp,adb"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x12

    aput-object v1, v0, v2

    new-instance v1, Lcom/kaizo/lol/Tweaks$Tweak;

    const-string v11, "while iptables -C OUTPUT -j REJECT 2>/dev/null; do iptables -D OUTPUT -j REJECT 2>/dev/null || break; done; true"

    const-string v4, "kill_switch"

    const-string v5, "Internet Kill Switch"

    const-string v6, "Starts off. Blocks internet access while on; turns on again each time root is taken. At root it runs alone at the end"

    const-string v7, "Network \u00b7 Internet"

    const/4 v9, 0x0

    const-string v10, "iptables -C OUTPUT -j REJECT 2>/dev/null || iptables -I OUTPUT -j REJECT"

    move-object v3, v1

    invoke-direct/range {v3 .. v12}, Lcom/kaizo/lol/Tweaks$Tweak;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/16 v2, 0x13

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/kaizo/lol/Tweaks;->ALL:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 495
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 496
    return-void
.end method

.method static action(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;
    .locals 3

    .line 561
    invoke-static {p0}, Lcom/kaizo/lol/Tweaks;->byId(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Tweak;

    move-result-object p0

    .line 562
    if-eqz p0, :cond_1

    iget-boolean v0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 565
    :cond_0
    iget-object p0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->run:Ljava/lang/String;

    invoke-static {p0}, Lcom/kaizo/lol/Tweaks;->exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object p0

    return-object p0

    .line 563
    :cond_1
    :goto_0
    new-instance p0, Lcom/kaizo/lol/Tweaks$Result;

    const/4 v0, 0x1

    const-string v1, "Unknown bypass"

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    return-object p0
.end method

.method static applyEnabled(Lcom/kaizo/lol/Policy;)Ljava/lang/String;
    .locals 15

    .line 580
    invoke-virtual {p0}, Lcom/kaizo/lol/Policy;->tweaksApplied()Ljava/util/Set;

    move-result-object v0

    .line 581
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 582
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 583
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 584
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 585
    nop

    .line 586
    nop

    .line 587
    sget-object v5, Lcom/kaizo/lol/Tweaks;->ALL:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "kill_switch"

    if-eqz v9, :cond_7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/kaizo/lol/Tweaks$Tweak;

    .line 588
    iget-boolean v11, v9, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    if-eqz v11, :cond_0

    .line 589
    const-string v10, "run"

    iget-object v11, v9, Lcom/kaizo/lol/Tweaks$Tweak;->run:Ljava/lang/String;

    invoke-static {v9, v10, v11}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 590
    iget-object v9, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 591
    goto :goto_0

    .line 593
    :cond_0
    invoke-static {p0, v9}, Lcom/kaizo/lol/Tweaks;->isOn(Lcom/kaizo/lol/Policy;Lcom/kaizo/lol/Tweaks$Tweak;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 594
    invoke-static {v9}, Lcom/kaizo/lol/Tweaks;->ensureScript(Lcom/kaizo/lol/Tweaks$Tweak;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 595
    add-int/lit8 v8, v8, 0x1

    .line 596
    goto :goto_0

    .line 598
    :cond_1
    iget-object v11, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "on"

    if-eqz v10, :cond_2

    .line 599
    iget-object v6, v9, Lcom/kaizo/lol/Tweaks$Tweak;->on:Ljava/lang/String;

    invoke-static {v9, v11, v6}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    .line 600
    :cond_2
    const-string v10, "wifi_adb"

    iget-object v12, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 603
    const-string v10, "setprop persist.adb.tcp.port 5555"

    invoke-static {v9, v11, v10}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 605
    :cond_3
    iget-object v10, v9, Lcom/kaizo/lol/Tweaks$Tweak;->on:Ljava/lang/String;

    invoke-static {v9, v11, v10}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 607
    :goto_1
    iget-object v9, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 608
    :cond_4
    iget-object v11, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {v0, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 609
    iget-object v11, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "off"

    if-eqz v10, :cond_5

    .line 610
    iget-object v6, v9, Lcom/kaizo/lol/Tweaks$Tweak;->off:Ljava/lang/String;

    invoke-static {v9, v11, v6}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 612
    :cond_5
    iget-object v10, v9, Lcom/kaizo/lol/Tweaks$Tweak;->off:Ljava/lang/String;

    invoke-static {v9, v11, v10}, Lcom/kaizo/lol/Tweaks;->piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    :goto_2
    iget-object v9, v9, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 616
    :cond_6
    :goto_3
    goto/16 :goto_0

    .line 617
    :cond_7
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    if-nez v6, :cond_9

    .line 618
    if-nez v8, :cond_8

    const-string p0, ""

    goto :goto_4

    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " bypass helper script could not be written"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_4
    return-object p0

    .line 620
    :cond_9
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 621
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 622
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 623
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    if-lez v11, :cond_a

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v11

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    add-int/2addr v11, v12

    const/16 v12, 0x708

    if-le v11, v12, :cond_a

    .line 624
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v0}, Lcom/kaizo/lol/Tweaks;->runBatch(Ljava/lang/String;Ljava/util/Map;)V

    .line 625
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 627
    :cond_a
    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 628
    goto :goto_5

    .line 629
    :cond_b
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_c

    .line 630
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/kaizo/lol/Tweaks;->runBatch(Ljava/lang/String;Ljava/util/Map;)V

    .line 632
    :cond_c
    const/4 v1, 0x1

    if-eqz v6, :cond_e

    .line 633
    invoke-static {v6, v0}, Lcom/kaizo/lol/Tweaks;->runBatch(Ljava/lang/String;Ljava/util/Map;)V

    .line 636
    const-string v5, "kill_switch|on"

    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e

    invoke-interface {v2, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    .line 637
    const-string v6, "iptables -C OUTPUT -j REJECT 2>/dev/null"

    invoke-static {v6}, Lcom/kaizo/lol/Tweaks;->exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object v6

    .line 638
    iget-boolean v9, v6, Lcom/kaizo/lol/Tweaks$Result;->answered:Z

    if-eqz v9, :cond_d

    iget-boolean v6, v6, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz v6, :cond_d

    move v6, v1

    goto :goto_6

    :cond_d
    move v6, v7

    :goto_6
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    :cond_e
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 642
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 643
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 644
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 645
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 646
    sget-object v12, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "|on"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v0, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    .line 647
    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 649
    :cond_f
    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    :goto_8
    goto :goto_7

    .line 652
    :cond_10
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 653
    sget-object v11, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "|off"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_11

    .line 654
    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 656
    :cond_11
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 658
    :goto_a
    goto :goto_9

    .line 659
    :cond_12
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 660
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, "|run"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    .line 661
    invoke-interface {v9, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 663
    :cond_13
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 665
    :goto_c
    goto :goto_b

    .line 666
    :cond_14
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 667
    invoke-virtual {p0, v2, v1}, Lcom/kaizo/lol/Policy;->setTweakApplied(Ljava/lang/String;Z)V

    .line 668
    goto :goto_d

    .line 669
    :cond_15
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 670
    invoke-virtual {p0, v2, v7}, Lcom/kaizo/lol/Policy;->setTweakApplied(Ljava/lang/String;Z)V

    .line 671
    goto :goto_e

    .line 672
    :cond_16
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 673
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    .line 674
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v1, :cond_17

    const-string v2, " bypass"

    goto :goto_f

    :cond_17
    const-string v2, " bypasses"

    :goto_f
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " on"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 676
    :cond_18
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v2, ", "

    if-nez v0, :cond_1b

    .line 677
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_19

    .line 678
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 680
    :cond_19
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v1, :cond_1a

    const-string v1, " action"

    goto :goto_10

    :cond_1a
    const-string v1, " actions"

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 682
    :cond_1b
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 683
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1c

    .line 684
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 686
    :cond_1c
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " off"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    :cond_1d
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1f

    .line 689
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1e

    .line 690
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    :cond_1e
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-static {v1, v10}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 694
    :cond_1f
    if-lez v8, :cond_20

    .line 695
    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " helper script failed)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 697
    :cond_20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static byId(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Tweak;
    .locals 3

    .line 499
    sget-object v0, Lcom/kaizo/lol/Tweaks;->ALL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/kaizo/lol/Tweaks$Tweak;

    .line 500
    iget-object v2, v1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 501
    return-object v1

    .line 503
    :cond_0
    goto :goto_0

    .line 504
    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ensureScript(Lcom/kaizo/lol/Tweaks$Tweak;)Z
    .locals 2

    .line 764
    const-string v0, "no_meta"

    iget-object v1, p0, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 765
    const-string p0, "/data/local/tmp/.sx7k/nometa.sh"

    const-string v0, "#!/system/bin/sh\n# No Meta: disables Meta telemetry/updater packages, bind-mounts blockers over\n# the updater APKs and telemetry daemons, and enforces OTA-disabling settings\n# until stopped with --stop.\nRUNFILE=/dev/.nometa_running\nPIDFILE=/dev/.nometa.pid\nEMPTYRC=/dev/.nometa_empty.rc\n\nPKGS=\"\ncom.oculus.updater\ncom.oculus.nux.ota\ncom.oculus.ovrmonitormetricsservice\ncom.oculus.devicecheckinservice\ncom.oculus.bugreportuploader\ncom.oculus.bugreportservice\ncom.meta.federatedcomputing.oculus\ncom.oculus.q4b.mdm\ncom.oculus.q4bservice\ncom.oculus.companion.server\ncom.oculus.panelapp.devicepairing\n\"\n\nPROTECTED_APKS=\"\n/system_ext/priv-app/OSUpdater/OSUpdater.apk\n/product/priv-app/Q4BService/Q4BService.apk\n/system_ext/priv-app/CompanionServer/CompanionServer.apk\n\"\n\nTELEMETRY_BINS=\"\n/system_ext/bin/telemetry\n/system_ext/bin/crashtelemetry\n/system_ext/bin/wifitelemetry\n\"\n\nTELEMETRY_RCS=\"\n/system_ext/etc/init/telemetry.rc\n/system_ext/etc/init/crashtelemetry.rc\n/system_ext/etc/init/wifitelemetry.rc\n/system_ext/etc/init/vendor.oculus.hardware.telemetry@1.0-service.rc\n\"\n\nBUSYBOX=\"\"\n\npick_busybox() {\n  if [ -x /data/adb/ksu/bin/busybox ]; then\n    BUSYBOX=/data/adb/ksu/bin/busybox\n  elif command -v busybox >/dev/null 2>&1; then\n    BUSYBOX=busybox\n  else\n    BUSYBOX=\"\"\n  fi\n}\n\nmounted_path() {\n  grep -qF \" $1 \" /proc/mounts 2>/dev/null\n}\n\nbind_true() {\n  target=\"$1\"\n  [ -f \"$target\" ] || return 0\n  mounted_path \"$target\" && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" mount -o bind /system/bin/true \"$target\" 2>/dev/null && return 0\n  fi\n  mount -o bind /system/bin/true \"$target\" 2>/dev/null\n}\n\nbind_empty() {\n  target=\"$1\"\n  [ -f \"$target\" ] || return 0\n  mounted_path \"$target\" && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" mount -o bind \"$EMPTYRC\" \"$target\" 2>/dev/null && return 0\n  fi\n  mount -o bind \"$EMPTYRC\" \"$target\" 2>/dev/null\n}\n\nunmount_path() {\n  target=\"$1\"\n  [ -n \"$target\" ] || return 0\n  umount \"$target\" 2>/dev/null && return 0\n  if [ -n \"$BUSYBOX\" ]; then\n    \"$BUSYBOX\" umount \"$target\" 2>/dev/null && return 0\n  fi\n  umount -l \"$target\" 2>/dev/null || true\n}\n\nread_pidfile() {\n  [ -f \"$PIDFILE\" ] || return 1\n  p=$(tr -cd \'0-9\' < \"$PIDFILE\" 2>/dev/null)\n  [ -n \"$p\" ] || return 1\n  echo \"$p\"\n}\n\npid_is_loop() {\n  p=\"$1\"\n  case \"$p\" in \'\'|*[!0-9]*) return 1 ;; esac\n  kill -0 \"$p\" 2>/dev/null || return 1\n  tr \'\\0\' \' \' < \"/proc/$p/cmdline\" 2>/dev/null | grep -q \'nometa\\.sh\'\n}\n\nfind_loops() {\n  seen=\"\"\n  if [ -f \"$PIDFILE\" ]; then\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"$p\"\n      seen=\" $p \"\n    fi\n  fi\n  if command -v pgrep >/dev/null 2>&1; then\n    for p in $(pgrep -f \'[n]ometa\\.sh --loop\' 2>/dev/null); do\n      case \"$seen\" in *\" $p \"*) continue ;; esac\n      pid_is_loop \"$p\" || continue\n      echo \"$p\"\n      seen=\"$seen$p \"\n    done\n  fi\n}\n\ndisable_all() {\n  pick_busybox\n  : > \"$EMPTYRC\" 2>/dev/null\n\n  for apk in $PROTECTED_APKS; do\n    bind_true \"$apk\"\n  done\n  for bin in $TELEMETRY_BINS; do\n    bind_true \"$bin\"\n  done\n  for rc in $TELEMETRY_RCS; do\n    bind_empty \"$rc\"\n  done\n\n  for pkg in $PKGS; do\n    pkill -f \"$pkg\" 2>/dev/null\n    am force-stop \"$pkg\" 2>/dev/null\n  done\n  for bin in $TELEMETRY_BINS; do\n    pkill -f \"$bin\" 2>/dev/null\n  done\n  pkill -f \"vendor.oculus.hardware.telemetry\" 2>/dev/null\n  setprop ctl.stop telemetry 2>/dev/null\n  setprop ctl.stop crashtelemetry 2>/dev/null\n  setprop ctl.stop wifitelemetry 2>/dev/null\n  setprop ctl.stop oculus-hardware-telemetry-1-0 2>/dev/null\n\n  for pkg in $PKGS; do\n    if pm path \"$pkg\" >/dev/null 2>&1; then\n      pm disable-user --user 0 \"$pkg\" >/dev/null 2>&1\n    fi\n  done\n\n  settings put global ota_update_server_url http://127.0.0.1/ 2>/dev/null\n  settings put global ota_download_url http://127.0.0.1/ 2>/dev/null\n  oculuspreferences --setc auto_up_defer_time_ms 999999999999 2>/dev/null\n  oculuspreferences --setc app_auto_updates_enabled 0 2>/dev/null\n  oculuspreferences --setc update_before_shutdown_enabled 0 2>/dev/null\n  update_engine_client --cancel 2>/dev/null\n  update_engine_client --reset_status 2>/dev/null\n}\n\nrestore_all() {\n  pick_busybox\n  for apk in $PROTECTED_APKS; do\n    unmount_path \"$apk\"\n  done\n  for bin in $TELEMETRY_BINS; do\n    unmount_path \"$bin\"\n  done\n  for rc in $TELEMETRY_RCS; do\n    unmount_path \"$rc\"\n  done\n  rm -f \"$EMPTYRC\" 2>/dev/null\n\n  settings delete global ota_update_server_url 2>/dev/null\n  settings delete global ota_download_url 2>/dev/null\n  oculuspreferences --setc auto_up_defer_time_ms 0 2>/dev/null\n  oculuspreferences --setc app_auto_updates_enabled 1 2>/dev/null\n  oculuspreferences --setc update_before_shutdown_enabled 1 2>/dev/null\n\n  for pkg in $PKGS; do\n    pm enable --user 0 \"$pkg\" >/dev/null 2>&1 || pm enable \"$pkg\" >/dev/null 2>&1\n  done\n\n  setprop ctl.start telemetry 2>/dev/null\n  setprop ctl.start crashtelemetry 2>/dev/null\n  setprop ctl.start wifitelemetry 2>/dev/null\n  setprop ctl.start oculus-hardware-telemetry-1-0 2>/dev/null\n  update_engine_client --reset_status 2>/dev/null\n}\n\nstart_loop() {\n  for p in $(find_loops); do\n    echo \"nometa already running (pid $p)\"\n    return 0\n  done\n  if [ \"$(id -u 2>/dev/null)\" != \"0\" ]; then\n    echo \"nometa needs root\" >&2\n    return 1\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  if command -v setsid >/dev/null 2>&1; then\n    setsid sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  elif command -v nohup >/dev/null 2>&1; then\n    nohup sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  else\n    sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  fi\n  i=0\n  while [ \"$i\" -lt 20 ]; do\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"nometa started (pid $p)\"\n      return 0\n    fi\n    sleep 0.1 2>/dev/null || sleep 1\n    i=$((i + 1))\n  done\n  echo \"nometa loop did not start\" >&2\n  return 1\n}\n\nstop_loop() {\n  for p in $(find_loops); do\n    kill -TERM \"$p\" 2>/dev/null\n  done\n  sleep 0.2 2>/dev/null || true\n  pids=$(find_loops)\n  for p in $pids; do\n    pkill -9 -P \"$p\" 2>/dev/null\n    kill -9 \"$p\" 2>/dev/null\n  done\n  if command -v pkill >/dev/null 2>&1; then\n    pkill -9 -f \'[n]ometa\\.sh --loop\' 2>/dev/null\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  restore_all\n  echo \"nometa stopped\"\n  return 0\n}\n\nloop_main() {\n  existing=$(read_pidfile)\n  if [ -n \"$existing\" ] && [ \"$existing\" != \"$$\" ] && pid_is_loop \"$existing\"; then\n    exit 0\n  fi\n  echo $$ > \"$PIDFILE\"\n  touch \"$RUNFILE\"\n  trap \'rm -f \"$RUNFILE\" \"$PIDFILE\"; exit 0\' TERM INT HUP\n\n  i=0\n  while [ \"$i\" -lt 13 ]; do\n    disable_all\n    if ! pm path com.oculus.updater >/dev/null 2>&1 \\\n       || [ \"$(pm list packages -d 2>/dev/null | grep -c com.oculus.updater)\" -ge 1 ] \\\n       || mounted_path /system_ext/priv-app/OSUpdater/OSUpdater.apk; then\n      break\n    fi\n    i=$((i + 1))\n    sleep 10\n  done\n\n  while true; do\n    sleep 300\n    disable_all\n  done\n}\n\ncase \"$1\" in\n  --loop)\n    loop_main\n    exit 0\n    ;;\n  --stop)\n    stop_loop\n    exit $?\n    ;;\n  --status)\n    p=\"\"\n    for x in $(find_loops); do\n      p=\"$x\"\n      break\n    done\n    if [ -n \"$p\" ]; then\n      echo \"running (pid $p)\"\n      exit 0\n    fi\n    echo \"stopped\"\n    exit 1\n    ;;\n  \"\"|--start)\n    start_loop\n    exit $?\n    ;;\n  *)\n    echo \"usage: $0 [--start|--stop|--status]\" >&2\n    exit 2\n    ;;\nesac\n"

    invoke-static {p0, v0}, Lcom/kaizo/lol/Tweaks;->writeScript(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 767
    :cond_0
    const-string v0, "rainbow_led"

    iget-object p0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 768
    const-string p0, "/data/local/tmp/.sx7k/rainbow.sh"

    const-string v0, "#!/system/bin/sh\n# Rainbow LED: smoothly cycles the status LED RGB channels. --stop kills the\n# loop and restores the LED triggers and brightness captured when it started.\nRUNFILE=/dev/.rainbowled_running\nPIDFILE=/dev/.rainbowled.pid\nORIGDIR=/dev/.rainbowled_orig\nCHANNELS=\"red green blue\"\nSTEP=6\nTICK=0.05\n\nled_dir() {\n  for d in \"/sys/class/leds/$1\" \"/sys/class/leds/led:$1\" \"/sys/class/leds/led:$1-color\"; do\n    if [ -d \"$d\" ]; then\n      echo \"$d\"\n      return 0\n    fi\n  done\n  return 1\n}\n\nread_pidfile() {\n  [ -f \"$PIDFILE\" ] || return 1\n  p=$(tr -cd \'0-9\' < \"$PIDFILE\" 2>/dev/null)\n  [ -n \"$p\" ] || return 1\n  echo \"$p\"\n}\n\npid_is_loop() {\n  p=\"$1\"\n  case \"$p\" in \'\'|*[!0-9]*) return 1 ;; esac\n  kill -0 \"$p\" 2>/dev/null || return 1\n  tr \'\\0\' \' \' < \"/proc/$p/cmdline\" 2>/dev/null | grep -q \'rainbow\\.sh\'\n}\n\nfind_loops() {\n  seen=\"\"\n  if [ -f \"$PIDFILE\" ]; then\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"$p\"\n      seen=\" $p \"\n    fi\n  fi\n  if command -v pgrep >/dev/null 2>&1; then\n    for p in $(pgrep -f \'[r]ainbow\\.sh --loop\' 2>/dev/null); do\n      case \"$seen\" in *\" $p \"*) continue ;; esac\n      pid_is_loop \"$p\" || continue\n      echo \"$p\"\n      seen=\"$seen$p \"\n    done\n  fi\n}\n\nhue_to_rgb() {\n  h=$1\n  i=$(( (h / 60) % 6 ))\n  f=$(( h * 1000 / 60 - i * 1000 ))\n  q=$(( 1000 - f ))\n  case $i in\n    0) R=1000; G=$f;   B=0 ;;\n    1) R=$q;   G=1000; B=0 ;;\n    2) R=0;    G=1000; B=$f ;;\n    3) R=0;    G=$q;   B=1000 ;;\n    4) R=$f;   G=0;    B=1000 ;;\n    5) R=1000; G=0;    B=$q ;;\n  esac\n}\n\nsave_orig() {\n  mkdir -p \"$ORIGDIR\" 2>/dev/null || return 1\n  for ch in $CHANNELS; do\n    d=$(led_dir \"$ch\") || continue\n    if [ ! -f \"$ORIGDIR/$ch.trigger\" ]; then\n      raw=$(cat \"$d/trigger\" 2>/dev/null)\n      active=$(printf \'%s\\n\' \"$raw\" | tr \' \' \'\\n\' | sed -n \'s/^\\[\\(.*\\)\\]$/\\1/p\' | head -n 1)\n      if [ -z \"$active\" ]; then\n        active=$(printf \'%s\' \"$raw\" | tr \' \' \'\\n\' | head -n 1)\n      fi\n      [ -n \"$active\" ] || active=none\n      printf \'%s\\n\' \"$active\" > \"$ORIGDIR/$ch.trigger\"\n    fi\n    if [ ! -f \"$ORIGDIR/$ch.brightness\" ]; then\n      cat \"$d/brightness\" 2>/dev/null > \"$ORIGDIR/$ch.brightness\"\n    fi\n  done\n  return 0\n}\n\nrestore_leds() {\n  ACCENT_R=150\n  ACCENT_G=0\n  ACCENT_B=255\n  for ch in $CHANNELS; do\n    d=$(led_dir \"$ch\") || continue\n    max=255\n    v=$(cat \"$d/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) max=$v ;; esac\n    case \"$ch\" in\n      red)   val=$(( ACCENT_R * max / 255 )) ;;\n      green) val=$(( ACCENT_G * max / 255 )) ;;\n      blue)  val=$(( ACCENT_B * max / 255 )) ;;\n    esac\n    echo none > \"$d/trigger\" 2>/dev/null\n    echo \"$val\" > \"$d/brightness\" 2>/dev/null\n  done\n  rm -rf \"$ORIGDIR\" 2>/dev/null\n  rm -f \"$RUNFILE\" \"$PIDFILE\" 2>/dev/null\n}\n\nstart_loop() {\n  for p in $(find_loops); do\n    echo \"rainbow already running (pid $p)\"\n    return 0\n  done\n  if [ \"$(id -u 2>/dev/null)\" != \"0\" ]; then\n    echo \"rainbow needs root\" >&2\n    return 1\n  fi\n  have=0\n  for ch in $CHANNELS; do\n    if led_dir \"$ch\" >/dev/null 2>&1; then\n      have=1\n    fi\n  done\n  if [ \"$have\" -ne 1 ]; then\n    echo \"no status LED channels found under /sys/class/leds\" >&2\n    return 1\n  fi\n  rm -f \"$RUNFILE\" \"$PIDFILE\"\n  if command -v setsid >/dev/null 2>&1; then\n    setsid sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  elif command -v nohup >/dev/null 2>&1; then\n    nohup sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  else\n    sh \"$0\" --loop < /dev/null > /dev/null 2>&1 &\n  fi\n  i=0\n  while [ \"$i\" -lt 20 ]; do\n    p=$(read_pidfile)\n    if [ -n \"$p\" ] && pid_is_loop \"$p\"; then\n      echo \"rainbow started (pid $p)\"\n      return 0\n    fi\n    sleep 0.1 2>/dev/null || sleep 1\n    i=$((i + 1))\n  done\n  echo \"rainbow loop did not start\" >&2\n  return 1\n}\n\nstop_loop() {\n  for p in $(find_loops); do\n    kill -TERM \"$p\" 2>/dev/null\n  done\n  sleep 0.2 2>/dev/null || true\n  pids=$(find_loops)\n  for p in $pids; do\n    pkill -9 -P \"$p\" 2>/dev/null\n    kill -9 \"$p\" 2>/dev/null\n  done\n  if command -v pkill >/dev/null 2>&1; then\n    pkill -9 -f \'[r]ainbow\\.sh --loop\' 2>/dev/null\n  fi\n  sleep 0.2 2>/dev/null || true\n  restore_leds\n  left=$(find_loops)\n  if [ -n \"$left\" ]; then\n    echo \"rainbow still running (pid $left)\" >&2\n    return 1\n  fi\n  echo \"rainbow stopped\"\n  return 0\n}\n\nloop_main() {\n  existing=$(read_pidfile)\n  if [ -n \"$existing\" ] && [ \"$existing\" != \"$$\" ] && pid_is_loop \"$existing\"; then\n    exit 0\n  fi\n  echo $$ > \"$PIDFILE\"\n  touch \"$RUNFILE\"\n  trap \'rm -f \"$RUNFILE\" \"$PIDFILE\"; exit 0\' TERM INT HUP\n\n  save_orig\n\n  RED_DIR=$(led_dir red)\n  GREEN_DIR=$(led_dir green)\n  BLUE_DIR=$(led_dir blue)\n\n  RED_MAX=255\n  GREEN_MAX=255\n  BLUE_MAX=255\n  if [ -n \"$RED_DIR\" ]; then\n    v=$(cat \"$RED_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) RED_MAX=$v ;; esac\n    echo none > \"$RED_DIR/trigger\" 2>/dev/null\n  fi\n  if [ -n \"$GREEN_DIR\" ]; then\n    v=$(cat \"$GREEN_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) GREEN_MAX=$v ;; esac\n    echo none > \"$GREEN_DIR/trigger\" 2>/dev/null\n  fi\n  if [ -n \"$BLUE_DIR\" ]; then\n    v=$(cat \"$BLUE_DIR/max_brightness\" 2>/dev/null)\n    case \"$v\" in \'\'|*[!0-9]*) : ;; *) BLUE_MAX=$v ;; esac\n    echo none > \"$BLUE_DIR/trigger\" 2>/dev/null\n  fi\n\n  HUE=0\n  while true; do\n    hue_to_rgb $HUE\n    if [ -n \"$RED_DIR\" ]; then\n      echo $(( R * RED_MAX / 1000 )) > \"$RED_DIR/brightness\" 2>/dev/null\n    fi\n    if [ -n \"$GREEN_DIR\" ]; then\n      echo $(( G * GREEN_MAX / 1000 )) > \"$GREEN_DIR/brightness\" 2>/dev/null\n    fi\n    if [ -n \"$BLUE_DIR\" ]; then\n      echo $(( B * BLUE_MAX / 1000 )) > \"$BLUE_DIR/brightness\" 2>/dev/null\n    fi\n    HUE=$(( (HUE + STEP) % 360 ))\n    sleep \"$TICK\" 2>/dev/null || sleep 1\n  done\n}\n\ncase \"$1\" in\n  --loop)\n    loop_main\n    exit 0\n    ;;\n  --stop)\n    stop_loop\n    exit $?\n    ;;\n  --status)\n    p=\"\"\n    for x in $(find_loops); do\n      p=\"$x\"\n      break\n    done\n    if [ -n \"$p\" ]; then\n      echo \"running (pid $p)\"\n      exit 0\n    fi\n    echo \"stopped\"\n    exit 1\n    ;;\n  \"\"|--start)\n    start_loop\n    exit $?\n    ;;\n  *)\n    echo \"usage: $0 [--start|--stop|--status]\" >&2\n    exit 2\n    ;;\nesac\n"

    invoke-static {p0, v0}, Lcom/kaizo/lol/Tweaks;->writeScript(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 770
    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;
    .locals 11

    .line 730
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\necho KUMPER_RC=$?\necho KUMPER_TWEAK_DONE\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 731
    invoke-static {p0}, Lcom/kaizo/lol/Hider;->rootScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 732
    nop

    .line 733
    nop

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 735
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, -0x1

    move v4, v2

    move v5, v4

    move v6, v3

    :goto_0
    const/4 v7, 0x1

    if-ge v4, v1, :cond_3

    aget-object v8, p0, v4

    .line 736
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 737
    const-string v9, "KUMPER_RC="

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 738
    nop

    .line 740
    :try_start_0
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 743
    goto :goto_1

    .line 741
    :catch_0
    move-exception v5

    .line 742
    nop

    .line 743
    move v6, v3

    :goto_1
    move v5, v7

    goto :goto_2

    .line 744
    :cond_0
    const-string v7, "KUMPER_TWEAK_DONE"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    .line 745
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_1

    .line 746
    const/16 v7, 0xa

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 748
    :cond_1
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 735
    :cond_2
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 751
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 752
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x384

    if-le v0, v1, :cond_4

    .line 753
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n(cut)"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 755
    :cond_4
    if-nez v5, :cond_6

    .line 757
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p0, "No answer from root"

    :cond_5
    invoke-direct {v0, v2, v2, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    return-object v0

    .line 759
    :cond_6
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    if-nez v6, :cond_7

    move v2, v7

    :cond_7
    invoke-direct {v0, v2, v7, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    return-object v0
.end method

.method static isOn(Lcom/kaizo/lol/Policy;Lcom/kaizo/lol/Tweaks$Tweak;)Z
    .locals 1

    .line 512
    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    if-eqz v0, :cond_0

    .line 513
    const/4 p0, 0x0

    return p0

    .line 515
    :cond_0
    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Tweak;->defaultOn:Z

    if-eqz v0, :cond_1

    .line 516
    invoke-virtual {p0}, Lcom/kaizo/lol/Policy;->tweaksOff()Ljava/util/Set;

    move-result-object p0

    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 518
    :cond_1
    invoke-virtual {p0}, Lcom/kaizo/lol/Policy;->tweaksOn()Ljava/util/Set;

    move-result-object p0

    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static piece(Lcom/kaizo/lol/Tweaks$Tweak;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 702
    iget-object v0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    iget-object p0, p0, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "echo TWEAK "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\nK_RC=$?; echo KUMPER_RES "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " $K_RC\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static runBatch(Ljava/lang/String;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 708
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "echo KUMPER_TWEAK_DONE\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/kaizo/lol/Hider;->rootScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 709
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    aget-object v3, p0, v2

    .line 710
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 711
    const-string v4, "KUMPER_RES "

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 712
    goto :goto_3

    .line 714
    :cond_0
    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 715
    array-length v4, v3

    const/4 v5, 0x4

    if-eq v4, v5, :cond_1

    .line 716
    goto :goto_3

    .line 720
    :cond_1
    const/4 v4, 0x3

    const/4 v5, 0x1

    :try_start_0
    aget-object v4, v3, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v4, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v1

    .line 723
    :goto_1
    goto :goto_2

    .line 721
    :catch_0
    move-exception v4

    .line 722
    move v4, v1

    .line 724
    :goto_2
    aget-object v5, v3, v5

    const/4 v6, 0x2

    aget-object v3, v3, v6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "|"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {p1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 709
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 726
    :cond_3
    return-void
.end method

.method static save(Lcom/kaizo/lol/Policy;Lcom/kaizo/lol/Tweaks$Tweak;Z)V
    .locals 1

    .line 523
    iget-boolean v0, p1, Lcom/kaizo/lol/Tweaks$Tweak;->defaultOn:Z

    if-eqz v0, :cond_0

    .line 524
    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/kaizo/lol/Policy;->setTweakOff(Ljava/lang/String;Z)V

    goto :goto_0

    .line 526
    :cond_0
    iget-object p1, p1, Lcom/kaizo/lol/Tweaks$Tweak;->id:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/kaizo/lol/Policy;->setTweak(Ljava/lang/String;Z)V

    .line 528
    :goto_0
    return-void
.end method

.method static showIndicator(Lcom/kaizo/lol/Policy;)V
    .locals 3

    .line 1
    const-string v0, "echo LED_LS=$(ls /sys/class/leds 2>/dev/null | tr \'\\n\' \',\')\nfor c in red green blue; do\n  d=/sys/class/leds/$c\n  if [ -d \"$d\" ]; then\n    m=$(cat \"$d/max_brightness\" 2>/dev/null)\n    case \"$m\" in \'\'|*[!0-9]*) m=255 ;; esac\n    case \"$c\" in red) a=150 ;; green) a=0 ;; blue) a=255 ;; esac\n    v=$(( a * m / 255 ))\n    echo none > \"$d/trigger\" 2>/dev/null\n    echo \"$v\" > \"$d/brightness\" 2>/dev/null\n    rb=$(cat \"$d/brightness\" 2>/dev/null)\n    echo \"LED_${c}=dir_ok max=$m wrote=$v now=$rb\"\n  else\n    echo \"LED_${c}=missing\"\n  fi\ndone\ntrue"

    invoke-static {v0}, Lcom/kaizo/lol/Tweaks;->exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "LED indicator: "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, "adb="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/kaizo/lol/Adb;->connected()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, " haveRoot="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/kaizo/lol/Shell;->haveRoot()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, v1, Lcom/kaizo/lol/Tweaks$Result;->text:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/kaizo/lol/Policy;->note(Ljava/lang/String;)V

    return-void
.end method

.method static set(Ljava/lang/String;Z)Lcom/kaizo/lol/Tweaks$Result;
    .locals 6

    .line 532
    invoke-static {p0}, Lcom/kaizo/lol/Tweaks;->byId(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Tweak;

    move-result-object v0

    .line 533
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_7

    iget-boolean v3, v0, Lcom/kaizo/lol/Tweaks$Tweak;->action:Z

    if-eqz v3, :cond_0

    goto :goto_2

    .line 536
    :cond_0
    invoke-static {v0}, Lcom/kaizo/lol/Tweaks;->ensureScript(Lcom/kaizo/lol/Tweaks$Tweak;)Z

    move-result v3

    .line 537
    if-eqz p1, :cond_1

    if-nez v3, :cond_1

    .line 538
    new-instance p0, Lcom/kaizo/lol/Tweaks$Result;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Could not write the helper script in /data/local/tmp/.sx7k"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Lcom/kaizo/lol/Tweaks;->lastWriteLog:Ljava/lang/String;

    if-eqz v5, :cond_log_empty

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_log_empty

    const-string p1, "\n\n"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    :cond_log_empty
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, v2, p1}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    return-object p0

    .line 540
    :cond_1
    if-eqz p1, :cond_2

    iget-object v0, v0, Lcom/kaizo/lol/Tweaks$Tweak;->on:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object v0, v0, Lcom/kaizo/lol/Tweaks$Tweak;->off:Ljava/lang/String;

    :goto_0
    invoke-static {v0}, Lcom/kaizo/lol/Tweaks;->exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object v0

    .line 541
    const-string v3, "kill_switch"

    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    iget-boolean p0, v0, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-nez p0, :cond_6

    .line 545
    const-string p0, "iptables -C OUTPUT -j REJECT 2>/dev/null"

    invoke-static {p0}, Lcom/kaizo/lol/Tweaks;->exec(Ljava/lang/String;)Lcom/kaizo/lol/Tweaks$Result;

    move-result-object p0

    .line 546
    if-eqz p1, :cond_3

    iget-boolean v3, p0, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-eqz v3, :cond_3

    .line 547
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    const-string p0, "Rule is in place (checked with iptables -C)"

    invoke-direct {v0, v2, v2, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    goto :goto_1

    .line 548
    :cond_3
    if-nez p1, :cond_4

    iget-boolean v3, p0, Lcom/kaizo/lol/Tweaks$Result;->answered:Z

    if-eqz v3, :cond_4

    iget-boolean v3, p0, Lcom/kaizo/lol/Tweaks$Result;->ok:Z

    if-nez v3, :cond_4

    .line 549
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    const-string p0, "Rule is gone (checked with iptables -C)"

    invoke-direct {v0, v2, v2, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    goto :goto_1

    .line 550
    :cond_4
    if-eqz p1, :cond_5

    iget-boolean p0, p0, Lcom/kaizo/lol/Tweaks$Result;->answered:Z

    if-eqz p0, :cond_5

    .line 551
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    const-string p0, "Rule is not in place after the command"

    invoke-direct {v0, v1, v2, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    goto :goto_1

    .line 552
    :cond_5
    iget-boolean p0, v0, Lcom/kaizo/lol/Tweaks$Result;->answered:Z

    if-nez p0, :cond_6

    .line 553
    new-instance v0, Lcom/kaizo/lol/Tweaks$Result;

    const-string p0, "No answer from root; the rule could not be checked"

    invoke-direct {v0, v1, v1, p0}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    .line 556
    :cond_6
    :goto_1
    return-object v0

    .line 534
    :cond_7
    :goto_2
    new-instance p0, Lcom/kaizo/lol/Tweaks$Result;

    const-string p1, "Unknown bypass"

    invoke-direct {p0, v1, v2, p1}, Lcom/kaizo/lol/Tweaks$Result;-><init>(ZZLjava/lang/String;)V

    return-object p0
.end method

.method private static writeScript(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 8

    .line 781
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 782
    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    .line 783
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mkdir -p /data/local/tmp/.sx7k 2>/dev/null\nchmod 0700 /data/local/tmp/.sx7k 2>/dev/null\n: > "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\necho KUMPER_TWEAK_DONE\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/kaizo/lol/Hider;->rootScript(Ljava/lang/String;)Ljava/lang/String;

    .line 787
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 788
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 789
    const-string v5, "B=base64\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 790
    const-string v6, "command -v base64 >/dev/null 2>&1 || B=\'/data/adb/kumper/busybox base64\'\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 791
    move v5, v2

    :goto_1
    if-ge v5, v0, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v3, v6, :cond_0

    .line 792
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit16 v7, v3, 0x3e8

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 793
    const-string v7, "printf \'%s\' \'"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1, v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 794
    const-string v7, "\' | $B -d >> "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 795
    const-string v7, " 2>/dev/null\n"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 796
    nop

    .line 791
    add-int/lit8 v5, v5, 0x1

    move v3, v6

    goto :goto_1

    .line 798
    :cond_0
    const-string v5, "echo KUMPER_TWEAK_DONE\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 799
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/kaizo/lol/Hider;->rootScript(Ljava/lang/String;)Ljava/lang/String;

    .line 800
    goto :goto_0

    .line 801
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "chmod 0700 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " 2>/dev/null\nwc -c < "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " 2>/dev/null\necho KUMPER_TWEAK_DONE\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/kaizo/lol/Hider;->rootScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/kaizo/lol/Tweaks;->lastWriteLog:Ljava/lang/String;

    .line 804
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    move v1, v2

    :goto_2
    if-ge v1, v0, :cond_5

    aget-object v3, p0, v1

    .line 805
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 806
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "KUMPER_TWEAK_DONE"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 807
    goto :goto_3

    .line 810
    :cond_2
    :try_start_0
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    array-length p0, p1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long p0, p0

    cmp-long p0, v3, p0

    if-nez p0, :cond_3

    const/4 v2, 0x1

    :cond_3
    return v2

    .line 811
    :catch_0
    move-exception v3

    .line 804
    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 815
    :cond_5
    return v2
.end method
