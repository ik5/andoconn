# AndoConn

<p align="center">
  <img src="fastlane/metadata/android/en-US/images/icon.png" width="128" alt="AndoConn icon">
</p>

AndoConn is a read-only Android connectivity and network information dashboard
built with Flutter. It displays connectivity data exposed by public Android APIs
without changing device settings or running active network scans.

The app is written to be approachable for developers who have not worked with
Android before: the Kotlin and Dart code is commented, and plain-language guides
cover building, installing, debugging, testing, and how the pieces fit together.

## Screenshots

The dashboard is a single scrollable list of collapsible cards. Values that
identify a subscriber or a local address are blacked out in these captures.

<p>
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/1.png" width="32%" alt="Overview and Interfaces, IP and DNS cards">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/2.png" width="32%" alt="Cellular and SIM card with an LTE explanation dialog">
  <img src="fastlane/metadata/android/en-US/images/phoneScreenshots/3.png" width="32%" alt="Appearance and language menu">
</p>

| Screenshot | What you see |
| --- | --- |
| Left | Overview (airplane mode, default network, Android version, hardware features) and the start of Interfaces, IP & DNS |
| Middle | Cellular & SIM, with a tap-for-explanation dialog on **LTE**, and Bluetooth below |
| Right | The menu: refresh, system/light/dark appearance, language list, and version |

## Documentation

| I want to... | Read |
| --- | --- |
| Set up the tools and understand the project in plain language | [docs/GETTING_STARTED.md](docs/GETTING_STARTED.md) |
| Build an APK, install it on a phone, and deal with signing | [docs/BUILD_AND_INSTALL.md](docs/BUILD_AND_INSTALL.md) |
| Understand the folders, files, and data flow | [docs/CODE_TOUR.md](docs/CODE_TOUR.md) |
| Fix a build error, crash, or a field showing "Not available" | [docs/DEBUGGING.md](docs/DEBUGGING.md) |
| Run automated tests and a manual device checklist | [docs/TESTING.md](docs/TESTING.md) |
| See four real bugs found in this project and how they were fixed | [docs/BUG_FIX_EXAMPLES.md](docs/BUG_FIX_EXAMPLES.md) |
| Prepare an F-Droid submission | [docs/FDROID.md](docs/FDROID.md) |
| Publish signed APKs on a GitHub Release | [docs/GITHUB_RELEASES.md](docs/GITHUB_RELEASES.md) |
| Read Spanish and Portuguese translation review notes | [docs/l10n/README.md](docs/l10n/README.md) |

## Features

- **Overview**: airplane mode, data saver, default network transports, default
  data subscription and SIM, Android version/API level, security patch, and
  device feature support (Wi-Fi, cellular, Bluetooth, GPS, eSIM).
- **Interfaces, IP & DNS**: active network capabilities, link addresses, routes,
  DNS servers, search domains, private DNS, HTTP proxy, bandwidth estimates, and
  network interfaces (interface groups are counted and collapsed by default;
  down interfaces have their own collapsed subgroup).
- **Wi-Fi**: current connection state, SSID, signal strength, link speeds,
  frequency, channel, band, standard, and security type when exposed by Android.
- **Cellular & SIM**: mobile data state and per-SIM details exposed by Android,
  including carrier, SIM type (eSIM or physical SIM on Android 9+), MCC/MNC,
  country, roaming, network types, data state, overall signal level, and
  per-technology signal strengths (Android 10+).
- **Bluetooth**: adapter support and state, bonded devices, and connected-profile
  devices (device lists are counted and collapsed when they hold more than one
  entry).
- **Location & GPS**: location service and provider state, last known location
  fixes (counted and collapsed when there is more than one; includes a mock
  location flag), GNSS satellite counts, and average signal quality per
  constellation.
- **External IP**: opt-in lookup of the public IPv4 and IPv6 addresses through
  `ipify.org`.

The dashboard is one scrollable list of collapsible Material 3 cards with a
smaller app title that scrolls with the content. A hamburger menu offers a data
refresh action, system/light/dark mode and a language selector that lists only
languages with actual translations (English today), remembers both choices, and
shows the version. When a right-to-left translation such as Hebrew or Arabic is
added, selecting it mirrors the layout; interface text otherwise stays English.
Technical labels and values such as LTE, 5G NR, Wi-Fi standards, and SIM states
can be tapped for a plain-language explanation. Groups and the rows inside them
use alternating background shades to make lines easier to follow.
Pull-to-refresh reloads connectivity data, and runtime permissions are requested
only from the permission button in the relevant card. Denied or unavailable
values show **Not available** instead of failing the screen.

## Read-only and privacy

- No configuration changes, root, Shizuku, hidden APIs, privileged permissions,
  IMS/VoLTE/VoWiFi data, telemetry, or analytics.
- No active Wi-Fi or Bluetooth scans, saved Wi-Fi list, IMEI, IMSI, ICCID, SIM
  serial, phone number, BSSID, Bluetooth device addresses, or hardware MAC
  address collection.
- No TCP/UDP/SCTP sockets, open-port checks, VPN protocol or vendor
  identification, byte counters, or per-app data usage.
- DNS values are configured resolvers and search domains only; AndoConn does not
  perform DNS record lookups.
- The external IP check is never automatic. It runs only when the user presses
  **Check external IP**, sending HTTPS requests to:
  - IPv4: `https://api.ipify.org?format=json`
  - IPv6: `https://api6.ipify.org?format=json`
- Runtime permissions are requested only from the permission action in a
  section. Sections stay usable and show **Not available** when Android withholds
  data.

## Android support

- Android 7.0 and newer (API level 24+).
- Data availability is best-effort and depends on the Android version, device
  vendor, permissions, and system restrictions.
- SIM type (eSIM or physical SIM) uses `SubscriptionInfo.isEmbedded()` on
  Android 9+ (API 28+); older versions show **Not available** for SIM type.

### Permissions

- `INTERNET`: opt-in external IP lookup.
- `ACCESS_NETWORK_STATE`: active networks, capabilities, and link properties.
- `ACCESS_WIFI_STATE`: current Wi-Fi connection information.
- `ACCESS_FINE_LOCATION` and `ACCESS_COARSE_LOCATION`: Wi-Fi SSID and
  location/GNSS details.
- `READ_PHONE_STATE`: SIM and cellular details.
- `BLUETOOTH_CONNECT` on Android 12+ and `BLUETOOTH` on Android 11 and lower:
  Bluetooth device details.

## Quick start

Requires Flutter 3.50.3 / Dart 3.14.3 and Android SDK platform 36 with
build-tools 36. On this machine the Android SDK is at `/home/ik/Android/Sdk`, so
set:

```sh
export ANDROID_HOME="$HOME/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
```

Then, from the project root:

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --debug
```

Install and run on a connected phone (with USB debugging enabled):

```sh
flutter devices
flutter run -d <device-id>
# or install a built APK
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

Signed APKs for phones are on
[GitHub Releases](https://github.com/ik5/andoconn/releases). A local
`flutter build apk` without `android/key.properties` still uses the debug key;
do not distribute that file. See
[docs/GITHUB_RELEASES.md](docs/GITHUB_RELEASES.md),
[docs/BUILD_AND_INSTALL.md](docs/BUILD_AND_INSTALL.md), and
[docs/GETTING_STARTED.md](docs/GETTING_STARTED.md) if setting up a machine for
the first time.

## How it works in one paragraph

Kotlin readers in
`android/app/src/main/kotlin/com/linesip/andoconn/` query public Android APIs
and turn the results into plain maps of primitives, lists, and token strings
(such as `WIFI` or `SAE`). `MainActivity` exposes those maps over the
`com.linesip.andoconn/connectivity` method channel. On the Dart side,
`ConnectivityService` calls the channel, `ConnectivitySnapshot.fromMap` parses
the map into typed models, and widgets under `lib/ui/` render the cards and
translate tokens using `lib/l10n/app_en.arb`. The external IP button calls
`ExternalIpService` directly and is the only code that makes outbound network
requests. See [docs/CODE_TOUR.md](docs/CODE_TOUR.md) for the file-by-file map.

## Localization

Flutter UI labels live in `lib/l10n/app_en.arb` and are generated with
`gen-l10n` into `lib/l10n/generated/`. Native readers return stable tokens
instead of English text, and layout uses start/end and directional widgets so
additional languages (including right-to-left) can be added by adding an ARB
file.

## Credits

AndoConn was created using [OpenCode](https://opencode.ai), an AI coding agent.

## License

GPL-3.0-only. See [LICENSE](LICENSE).
