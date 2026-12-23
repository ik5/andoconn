# Debugging

This guide covers how to find out what went wrong when a build fails, the app
crashes, or a value shows as **Not available** when you expect data.

## First: which kind of problem is it?

| What you see | Where to look |
| --- | --- |
| `flutter analyze` or `flutter test` fails | Dart compile/test problem. Read the file:line in the output. |
| `flutter build apk` fails | Gradle/Kotlin/Android SDK problem. Read the first error in the output. |
| App installs but crashes on start | `adb logcat` (below). |
| App runs, but a card says **Not available** | Usually a permission or Android restriction, not a crash. Check the card's notice. |
| App runs on old build | Reinstall the new APK (`adb install -r ...`) or use `flutter run`. |

## Reading Flutter/Gradle build errors

Flutter prints a lot of lines. Fix the **first** error, ignore later ones until
you rebuild. Typical lines name the file and line number, for example:

```text
lib/ui/sections/wifi_section.dart:42:7: Error: ...
```

or for Kotlin:

```text
e: file:///.../ConnectivitySnapshotReader.kt:123:45 Unresolved reference: ...
```

Quick fixes for common environment problems:

```sh
# SDK not found
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"

# Licenses not accepted
flutter doctor --android-licenses

# Stale build after big changes
flutter clean
flutter pub get
flutter build apk --debug

# Flutter asks for packages while offline
flutter build apk --debug --no-pub
```

Run `flutter doctor -v` and fix real errors reported for the Android toolchain.
Warnings about duplicate `adb` binaries or an NDK path are usually harmless if
builds succeed.

## Live debugging with `flutter run`

Connect the phone (see [BUILD_AND_INSTALL.md](BUILD_AND_INSTALL.md)), then:

```sh
flutter run -d <device-id>
```

While it is running:

- `r` hot-reloads Dart changes (keeps app state). Kotlin changes need a full
  rebuild (`R` or restart `flutter run`).
- `R` restarts the app and reloads the Dart code.
- `d` detaches and leaves the app running.
- `q` quits.

Flutter errors and `debugPrint` messages from this app appear in the terminal
where `flutter run` is running.

## Reading Android logs with `adb logcat`

For crashes or Kotlin/Android errors, `adb logcat` shows everything the phone
logs. Find the device first:

```sh
adb devices
```

Then watch logs filtered to the app process (replace `<serial>` only if several
devices are connected):

```sh
adb logcat | grep -iE "andoconn|flutter|AndroidRuntime"
```

In another terminal, open the app or trigger the problem. Look for lines with:

- `AndroidRuntime` and `FATAL EXCEPTION` — an uncaught crash and stack trace.
- `flutter` — Dart/Flutter messages, including `Permission request failed`,
  `External IP lookup failed`, or `Could not open app settings`, which the
  dashboard logs when an action throws.
- `andoconn` — lines from Android about this package.

Useful alternatives:

```sh
# Clear old logs first, then reproduce the problem
adb logcat -c
adb logcat *:E | grep -iE "andoconn|flutter|AndroidRuntime"

# Only Flutter engine logs
adb logcat -s flutter

# Save a full log to a file for later reading
adb logcat -d > /tmp/opencode/andoconn-logcat.txt
```

The app is designed to catch Android API exceptions per section and return
empty values. A crash usually means a bug in the Flutter UI layer or startup, so
include the full `FATAL EXCEPTION` block when asking for help.

## Why does a field show "Not available"?

The dashboard shows **Not available** when Android does not give the app a
value. Check in this order:

1. **Permission notice on the card.** If it says a permission is required, tap
   **Grant permission**. If Android has stopped showing the dialog, tap **Open
   settings** and grant it in Android's app permissions screen. Return to the
   app; it refreshes automatically, or pull down to refresh.
2. **Location services or hardware off.** Turn on Location / Wi-Fi / mobile data
   / Bluetooth as appropriate. Wi-Fi SSID also needs precise (fine) location on
   most Android versions.
3. **Android version limits.** Several fields exist only on newer Android:
   receive/transmit link speed and dBm signal strength on Android 10+,
   Wi-Fi standard on Android 11+, Wi-Fi security type on Android 12+, private
   DNS fields on Android 9+. On older versions these rows are always
   "Not available".
4. **Android withholds it for this device/OEM.** Some vendors hide SIM names or
   Wi-Fi data even with permission granted. That is not something the app should
   bypass; report it as a limitation instead.
5. **Bug.** If the card shows no permission notice, permissions and settings
   are on, and the device is new enough, check `adb logcat` and the relevant
   reader in `android/app/src/main/kotlin/com/linesip/andoconn/`.

## Debugging the external IP button

- It should do nothing until pressed. If it seems to run on its own, check
  `_checkExternalIp` in `lib/ui/connectivity_dashboard_page.dart`.
- If both rows show **Request failed**, the phone may be offline, the network
  may block `ipify.org`, or (for IPv6) the mobile/Wi-Fi network may not provide
  IPv6. The app makes separate IPv4 and IPv6 requests, so one can succeed while
  the other fails.
- To see the HTTP behavior in a test without the internet, read
  `test/external_ip_service_test.dart`. It fake-replaces Dart's HTTP client.
- Check the request with the phone's browser or `curl` from a computer on the
  same network (`https://api.ipify.org?format=json` and
  `https://api6.ipify.org?format=json`). Do not add configurable endpoints or
  retries to the app as a workaround.

## Debugging permissions

Permission actions call `requestPermission` with one of three group names:

- `location` — fine + coarse location
- `phoneState` — `READ_PHONE_STATE`
- `bluetoothConnect` — `BLUETOOTH_CONNECT` on Android 12+ (no-op on older)

If tapping **Grant permission** does nothing visible on the phone, check that
the app is in the foreground, that the permission is still declared in
`android/app/src/main/AndroidManifest.xml`, and that Android has not permanently
denied it (then only **Open settings** can grant it). If two prompts are
triggered at once, the second call returns a channel error; the dashboard
ignores that and refreshes.

After changing permission in system settings, return to the app: the dashboard
reloads on resume.

## Debugging GNSS satellite counts

GNSS counts update only while the app is in the foreground, fine location is
granted, and the callback is registered. On pause or permission loss, the
reader clears the counts; the location card should show **Not available** for
satellite rows rather than old numbers. To test, open the app outdoors with
fine location granted, wait a few seconds, check counts, press Home, revoke
location in settings, reopen the app, and confirm the counts are gone.

## Inspecting generated localizations

If `AppLocalizations.of(context)` has no getter you expect:

1. Check the key exists in `lib/l10n/app_en.arb` (keys starting with `@` are
   metadata, not strings).
2. Run `flutter gen-l10n`.
3. Check `lib/l10n/generated/app_localizations_en.dart` has the getter.

If a string shows its key name or the UI is blank, you likely used a generated
method that takes a different placeholder type. Match the ARB `placeholders`
definition exactly.

## Getting help efficiently

When asking someone else, include:

- the command you ran;
- the full first error (not only the last line);
- whether `flutter analyze` and `flutter test` pass;
- phone model, Android version, and the app version/commit;
- relevant `adb logcat` lines;
- what you expected to see and what you saw instead (a screenshot or the exact
  row text helps).

Do not include personal data such as your SSID, carrier account details, or
location coordinates in bug reports unless you intend to share them.
