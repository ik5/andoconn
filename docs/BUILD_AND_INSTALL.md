# Build, install, and run

This guide covers building APKs, installing them on a real Android phone, and
what the build outputs mean. See [DEBUGGING.md](DEBUGGING.md) if a command
fails.

## Build a debug APK

From the project root:

```sh
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
flutter pub get
flutter build apk --debug
```

Output:

```text
build/app/outputs/flutter-apk/app-debug.apk
```

A debug APK is larger and slightly slower than a release APK, but it can be
debugged and does not need a release signing key. It is the right file for
testing on your own phone.

After changing Kotlin code, the manifest, resources, or dependencies, rebuild
the APK. Dart-only UI changes can also be tested with `flutter run` hot reload.

## Build a release APK

```sh
flutter build apk --release
```

Output:

```text
build/app/outputs/flutter-apk/app-release.apk
```

The release build is optimized and currently about 47 MB because it contains
all CPU architectures. To produce one smaller APK per CPU architecture:

```sh
flutter build apk --release --split-per-abi
```

That writes files such as `app-armeabi-v7a-release.apk` and
`app-arm64-v8a-release.apk`. Most modern phones use `arm64-v8a`.

### Signing warning

Look at `android/app/build.gradle.kts`: the release build type currently uses
`signingConfigs.getByName("debug")`, which is the Flutter template default. That
keeps local release builds working without setting up a keystore, but it means
the `app-release.apk` built here is signed with the debug key.

- Do **not** publish or distribute an APK signed with the debug key as an
  official release.
- **F-Droid signs apps with its own key** after building from source; the
  debug-signed APK is irrelevant to an F-Droid submission.
- If you later publish your own releases outside F-Droid, create your own
  release keystore, keep it out of git (the existing `.gitignore` already
  ignores `key.properties` and `*.jks`/`*.keystore`), and configure a release
  `signingConfig` in `android/app/build.gradle.kts`. Back up that key: losing it
  means you cannot update an installed app signed with it.

## Prepare the phone

These steps are for a typical Google Pixel (including Pixel 7); other brands
use similar wording under Settings.

1. **Enable developer options.** Open **Settings → About phone** and tap
   **Build number** seven times. Enter your PIN/pattern if asked.
2. **Enable USB debugging.** Open **Settings → System → Developer options** and
   turn on **USB debugging**.
3. Optional: turn on **Stay awake** while charging so the screen stays on
   during long builds.
4. Connect the phone to the computer with a USB **data** cable (some cables
   only charge).
5. A dialog appears on the phone: **Allow USB debugging?** Tick **Always allow
   from this computer** and tap **Allow**. If no dialog appears, try another
   cable/port, or open the USB notification and choose **File transfer / Android
   Auto**.

Check the connection:

```sh
adb devices
```

- `List of devices attached` followed by `<serial> device` means ready.
- `unauthorized` means the phone has not accepted the computer: unlock the
  phone and approve the prompt (or run `adb kill-server && adb start-server`).
- `no permissions` on Linux means your user needs USB access rules. Install
  your distribution's `android-sdk-platform-tools-common` / `android-udev`
  package, add yourself to the `plugdev` group (`sudo usermod -aG plugdev
  $USER`), log out and back in, then reconnect the phone.

Then ask Flutter what it can see:

```sh
flutter devices
```

## Install and run

### Option A: build, install, and attach logs (recommended for development)

```sh
flutter run -d <device-id>
```

Flutter builds the debug app, installs it through `adb`, starts it, and prints
logs. Press `r` for a Dart hot reload, `R` for a full restart, `q` to quit.

### Option B: install an APK you already built

```sh
# Debug APK
adb install -r build/app/outputs/flutter-apk/app-debug.apk

# Or a release APK
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

`-r` replaces an existing installation while keeping app data. If several
devices are connected, select one with `adb -s <serial> install -r ...`.

You can also install an APK without a cable by copying it to the phone and
opening it in a file manager, after allowing **Install unknown apps** for that
file manager.

Start the installed app from the launcher (the label is **AndoConn**) or with:

```sh
adb shell am start -n com.linesip.andoconn/.MainActivity
```

Uninstall with either:

```sh
adb uninstall com.linesip.andoconn
# or from the phone's app info screen
```

### Wireless debugging (optional, Android 11+)

If both devices are on the same network, open **Developer options → Wireless
debugging**, choose **Pair device with pairing code**, and run the two commands
the phone shows, for example:

```sh
adb pair 192.168.1.50:37123
adb connect 192.168.1.50:5555
```

Then use `flutter devices` and `flutter run -d 192.168.1.50:5555`.

## Build without network access

After `flutter pub get` has populated the package cache, add `--no-pub` to
build/test commands so Flutter does not try to refresh packages:

```sh
flutter build apk --debug --no-pub
flutter build apk --release --no-pub
```

## F-Droid and metadata

The repository includes F-Droid store metadata under
`fastlane/metadata/android/en-US/` (title, short description, full
description, and changelog). The app is licensed GPL-3.0-only; see `LICENSE`.
F-Droid builds and signs its own APK from source. See [FDROID.md](FDROID.md)
for what is ready and what still needs doing before submission.

## Common build problems

| Symptom | Likely cause and fix |
| --- | --- |
| `SDK location not found` | `ANDROID_HOME` / `ANDROID_SDK_ROOT` are not set. Export them and point at the Android SDK folder. |
| `You have not accepted the license agreements` | Run `flutter doctor --android-licenses` and accept all prompts. |
| Gradle fails with `NDK` warning or missing NDK | Usually only a warning. If the build actually fails, install the requested NDK with `sdkmanager` or update Android Gradle Plugin/Flutter. |
| Kotlin compile error pointing at a `.kt` file | Read the file and line number. Run `flutter build apk --debug` again after fixing; include the first error, not the last. |
| `Failed to download` / pub get timeout | Check internet/proxy, then rerun `flutter pub get`. Later builds can use `--no-pub`. |
| Build output seems stale after big changes | `flutter clean`, then `flutter pub get`, then rebuild. |
| `Waiting for another flutter command to release the startup lock` | Another `flutter` process is still running (for example a background build). Wait for it or stop it, then retry. |
| Build succeeds but phone still shows the old app | Reinstall with `adb install -r ...`, or `flutter run` to ensure the new APK is installed. |
| Release APK is very large | Build with `--split-per-abi`. |
| App installs but crashes immediately | Check `adb logcat` output as described in [DEBUGGING.md](DEBUGGING.md). |

## Build checklist

Before calling a build good:

1. `flutter gen-l10n` (if any ARB file changed)
2. `flutter analyze`
3. `flutter test`
4. `flutter build apk --debug`
5. Install on at least one real phone and follow the checklist in
   [TESTING.md](TESTING.md#manual-device-test-checklist).
