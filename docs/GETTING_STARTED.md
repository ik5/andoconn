# Getting started

This guide assumes no prior Android development experience. It explains the
pieces of the project in plain language and shows the shortest path from a
fresh checkout to a running app.

## What AndoConn is

AndoConn is a read-only dashboard for information your Android phone already
exposes through public Android APIs: active networks, interfaces, IP addresses,
DNS settings, Wi-Fi details, SIM/cellular state, Bluetooth devices, location
and GNSS status, and an optional external IP lookup.

<p>
  <img src="../fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" width="32%" alt="Overview and Interfaces, IP and DNS cards">
  <img src="../fastlane/metadata/android/en-US/images/phoneScreenshots/2.png" width="32%" alt="Cellular and SIM card with an LTE explanation dialog">
  <img src="../fastlane/metadata/android/en-US/images/phoneScreenshots/3.png" width="32%" alt="Appearance and language menu">
</p>

The app never changes phone settings and never scans for nearby Wi-Fi networks
or Bluetooth devices. The only actions a user can take are:

- pull down to refresh the snapshot, or use **Refresh** in the menu;
- expand or collapse a section;
- open the menu to choose System default, Light, or Dark appearance;
- open the menu to choose a language (only languages with translations are
  listed; a right-to-left language such as Hebrew or Arabic mirrors the layout);
- tap an underlined label or technical value to read its explanation;
- answer Android permission prompts;
- open Android's settings page for the app;
- press **Check external IP** to query `ipify.org`.

## Words you will see

| Term | Plain meaning |
| --- | --- |
| Flutter | The toolkit that builds the user interface. |
| Dart | The language used for the UI and tests in `lib/` and `test/`. |
| Widget | A Dart building block on screen, such as a text row or a card. |
| Kotlin | The language used for the Android-side code in `android/app/src/main/kotlin/`. |
| Native / platform code | Code that runs inside Android rather than in Dart. |
| Android SDK | The tools and Android library files used to build an APK. |
| `adb` | Android Debug Bridge: the command-line tool that talks to a phone over USB or Wi-Fi. |
| APK | The installable Android app file produced by a build. |
| Gradle | The build tool Android uses underneath `flutter build`. |
| Platform channel | A named message pipe between Dart and Kotlin (`com.linesip.andoconn/connectivity`). |
| Snapshot | One complete read of connectivity data, sent from Kotlin to Dart as a map. |
| Runtime permission | A permission Android asks the user about while the app is installed (for example location). |
| Normal permission | A permission granted at install time from the manifest (for example `ACCESS_NETWORK_STATE`). |
| Token | A short machine string from Kotlin such as `WIFI` or `SAE`; Dart turns it into readable text. |
| F-Droid | A catalogue of free/open-source Android apps built from source. |

## How the app works, end to end

```text
Android phone APIs
      │
      ▼
Kotlin readers in android/app/src/main/kotlin/com/linesip/andoconn/
      │  turn Android objects into plain maps/lists
      ▼
ConnectivitySnapshotReader.readSnapshot()
      │  called by MainActivity's "getSnapshot" method
      ▼
MethodChannel  com.linesip.andoconn/connectivity
      │
      ▼
ConnectivityService.loadSnapshot() in lib/connectivity/
      │
      ▼
ConnectivitySnapshot.fromMap() in lib/connectivity/connectivity_models.dart
      │
      ▼
Dashboard sections in lib/ui/ draw rows in cards
```

A second, independent path handles the external IP button:

```text
"Check external IP" button
      │  only when tapped
      ▼
ExternalIpService.lookup()  ──HTTPS──▶  api.ipify.org  (IPv4)
                            ──HTTPS──▶  api6.ipify.org (IPv6)
```

Permission prompts travel the other way: a button in the UI calls
`ConnectivityService.requestPermission(group)`, which reaches `MainActivity`,
shows Android's dialog, returns a boolean, and then the dashboard refreshes.

For a file-by-file description, read [CODE_TOUR.md](CODE_TOUR.md).

## What you need

- Linux, macOS, or Windows with a terminal. The commands in this repository
  were tested on Linux.
- Flutter **3.50.3** (which bundles Dart **3.14.3**). Check with:

  ```sh
  flutter --version
  ```

- Android SDK with:
  - platform **android-36**
  - build-tools **36.0.0**
  - platform-tools (`adb`)
- JDK **17 or newer** for Gradle. This machine has OpenJDK 27 and builds
  successfully with Java 17 bytecode settings; run `java -version` to check.
- For running on a phone: an Android 7.0+ device and a USB data cable.

You do **not** need Android Studio to build, test, or install from the command
line. Android Studio is only useful if you prefer a graphical debugger.

## Environment variables

Flutter/Gradle must find the Android SDK. Set these in your shell profile
(`~/.zshrc` or `~/.bashrc`) or in each terminal:

```sh
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$PATH:$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools"
```

On the machine where this project was developed the SDK is at
`/home/ik/Android/Sdk`, so the commands used here were:

```sh
ANDROID_HOME=/home/ik/Android/Sdk ANDROID_SDK_ROOT=/home/ik/Android/Sdk flutter analyze
```

If a new terminal cannot see the variables, pass them inline as above or open
a new terminal after editing your shell profile.

## One-time SDK preparation

If `flutter doctor` says the Android toolchain is missing and you already have
the Android SDK, only the licenses may need accepting:

```sh
flutter doctor --android-licenses
```

If a required SDK package is missing (check with `sdkmanager --list_installed`):

```sh
sdkmanager "platform-tools" "platforms;android-36" "build-tools;36.0.0"
```

Then check the environment:

```sh
flutter doctor -v
```

`flutter doctor` may warn about multiple `adb` binaries (here `/usr/bin/adb`
and `/home/ik/Android/Sdk/platform-tools/adb` exist). This warning is safe;
Flutter still finds a working `adb`. Put the SDK `platform-tools` directory
early in `PATH` if you want to prefer a specific copy.

## First run inside the project

From the project root (the folder containing `pubspec.yaml`):

```sh
# 1. Download Dart/Flutter packages listed in pubspec.yaml
flutter pub get

# 2. Regenerate Dart string getters from lib/l10n/app_en.arb
#    (needed after changing text or placeholders)
flutter gen-l10n

# 3. Static checks (should say "No issues found!")
flutter analyze

# 4. Automated tests (no phone or internet required)
flutter test
```

These commands do not need Android SDK environment variables once the SDK is
configured normally. For builds or device commands in this repository, keep
`ANDROID_HOME` and `ANDROID_SDK_ROOT` exported as shown above.

## Run on a phone

1. Enable **Developer options** and **USB debugging** on the phone. See
   [BUILD_AND_INSTALL.md](BUILD_AND_INSTALL.md#prepare-the-phone).
2. Connect the phone by USB and approve the debugging prompt on the phone.
3. Confirm the computer sees it:

   ```sh
   adb devices
   flutter devices
   ```

4. Start the app in debug mode on that device:

   ```sh
   flutter run -d <device-id>
   ```

   `<device-id>` is the identifier printed by `flutter devices`, for example
   `3B171FDH2000XX`. If only one device is connected you can often omit `-d`.

`flutter run` compiles Kotlin and Dart, installs the app, and attaches logs.
While it is running, press `r` to hot-reload Dart UI edits, `R` for a full
restart, and `q` to quit.

If you only want to build an installable file and copy it to a phone later,
see [BUILD_AND_INSTALL.md](BUILD_AND_INSTALL.md).

## Where to find things

| You want to... | Start here |
| --- | --- |
| Understand the whole codebase | [CODE_TOUR.md](CODE_TOUR.md) |
| Build an APK and install it on a phone | [BUILD_AND_INSTALL.md](BUILD_AND_INSTALL.md) |
| Diagnose a build error or runtime problem | [DEBUGGING.md](DEBUGGING.md) |
| Run tests and test manually on a phone | [TESTING.md](TESTING.md) |
| Read the four bug-fix examples | [BUG_FIX_EXAMPLES.md](BUG_FIX_EXAMPLES.md) |
| Prepare an F-Droid submission | [FDROID.md](FDROID.md) |

## The smallest safe change loop

1. Check the section in [CODE_TOUR.md](CODE_TOUR.md) that owns the code.
2. Make the smallest change.
3. Run `flutter analyze` and `flutter test`.
4. If Kotlin, manifest, or dependency files changed, rebuild an APK.
5. Test on a real phone for anything involving Android data or permissions.
6. Update the relevant doc and tests if behavior changed.
