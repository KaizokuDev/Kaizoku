# Smali to Java migration

Status of the app's own classes (the Kotlin runtime, androidx and the WADB library are
dependencies, not part of this migration).

| Class | Smali lines | State |
|---|---|---|
| `lol.stripes.groot.Native` | 38 | Java |
| `Kz` (+ `Kz.Click`) | 40 | Java |
| `Shell` (+ `Shell.Out`) | 658 | Java |
| `Adb` (+ `Watcher`, `Done`) | 1697 | Java |
| `Gen` | 83 | Java |
| `BootReceiver` | 126 | Java |
| `Pvm` (+ `Pvm.Image`) | 750 | Java |
| `Vault` | 751 | Java |
| `Sys` (+ `Sys.App`) | 861 | Java |
| `Profile` | 1017 | Java |
| `Policy` | 1095 | Java |
| `Hider` (+ `Hider.Status`) | 1685 | Java |
| `Tweaks` (+ `Tweak`, `Result`; scripts split into `Scripts`) | 2515 | Java |
| `Ui` (+ `Ui.Switch`) | 1693 | Java |
| `Rooter` (+ inner classes) | 9305 | Java |
| `MainActivity` (+ `$1`..`$5`, `Tab`, `Tool`) | 14882 | Java |

16 of 16 app classes are in Java. `app/` now carries the complete app logic; the
`build-tools/smali-tree/` decode is kept only as the original reference and as path A for
producing an installable APK without a full Android SDK/Gradle setup.

## Notes carried into the Java

- The `~150` Kotlin synthetic lambda classes collapse into real Java lambdas and one
  `Kz.Click(id)` dispatcher that calls `MainActivity.kzClick(int, View)` — the dispatcher and
  that switch are the shape `MainActivity` is being ported into.
- `Native` keeps its original package `lol.stripes.groot` and its public class/method
  visibility so the native `.so` resolves `Java_lol_stripes_groot_Native_*` unchanged.
- `Tweaks` keeps the two large shell payloads (No Meta, Rainbow LED) verbatim in `Scripts`.
- `Ui.tintFor` now switches on `R.drawable.*` symbols instead of the apktool-pinned resource
  ids, so it tracks whatever ids aapt generates.
- `public.xml` from the decode is dropped in `app/` so aapt regenerates `R`.

## Verification

These sources were transliterated from the smali one method at a time and preserve its exact
control flow. There is no Android SDK in the porting environment, so instead of a real Gradle
build, every class was checked with a javac-based proxy harness (a hand-built `android.jar`
stub plus stub classes for the `wadb` dependency), compiled together and re-checked after each
batch of edits. That harness reports only two kinds of error, both expected and tracked rather
than bugs in the port:

- `package R does not exist` — the proxy has no aapt, so no `R` class is ever generated. A
  real Gradle build resolves this immediately from `app/src/main/res/`.
- Gaps in the hand-written `wadb` stub's surface (`Adb.java`) — the stub only covers the calls
  `Adb` makes, not the full real `com.github.trinadhthatakula:wadb` API, so a few of its
  methods/overloads are missing from the stub. A real Gradle build resolves these from the
  actual dependency.

Build `app/` in Android Studio (or `./gradlew assembleDebug`) on a machine with the Android
SDK to get a real compile check and an installable APK; the smali build (path A in the
README) remains available as a second, independent way to produce one.

## Next

- Confirm the `wadb` dependency coordinate/version in `app/build.gradle` against what the
  original APK was built with (see the README's "WADB dependency" note).
- Do a real Gradle/Android Studio build to catch anything the javac proxy harness couldn't
  (resource references, manifest issues, the native lib ABI, etc.) and fix forward from there.
- Once `app/` builds and installs cleanly on its own, `build-tools/smali-tree/` can be dropped
  if you no longer want path A around.
