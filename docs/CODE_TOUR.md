# Code tour

This is a map of the repository. You do not need to read every file to make a
small change; find the section that matches what you want to change.

## Repository layout

```text
android/                         Android project wrapper and Kotlin code
  app/src/main/
    AndroidManifest.xml          Permissions and app/activity declaration
    kotlin/com/linesip/andoconn/ The "native" Android-side readers
lib/                             Dart/Flutter application code
  main.dart                      App widget, themes, localization wiring
  connectivity/                  Models, platform channel wrapper, external IP
  l10n/                          UI strings (app_en.arb template plus translations) and generated getters
  ui/                            Dashboard page, sections, widgets, helpers
test/                            Automated tests (Dart, no phone required)
docs/                            Guides (this folder)
fastlane/metadata/android/       F-Droid store listing text
```

Generated files under `lib/l10n/generated/` are produced by `flutter gen-l10n`.
Do not edit them by hand; edit `lib/l10n/app_en.arb` and regenerate.

## The two languages and why

- **Kotlin** talks to Android. Android framework classes (`ConnectivityManager`,
  `WifiManager`, `TelephonyManager`, `LocationManager`, `BluetoothAdapter`) exist
  only on the Android side. Kotlin converts those objects into simple maps and
  lists.
- **Dart** draws the interface, formats values, and translates strings. It never
  calls Android directly; it receives one map per refresh through a named
  `MethodChannel`.

This split keeps Android-specific code small and makes almost everything else
testable without a phone.

## Android side

All files are in `android/app/src/main/kotlin/com/linesip/andoconn/`.

### `MainActivity.kt`

The entry point Android starts. It creates one `ConnectivitySnapshotReader` and
sets up the method channel `com.linesip.andoconn/connectivity`:

| Method call | Arguments | Result |
| --- | --- | --- |
| `getSnapshot` | none | One snapshot map from `ConnectivitySnapshotReader.readSnapshot()` |
| `requestPermission` | `{"group": "location" \| "phoneState" \| "bluetoothConnect"}` | `true` if all requested permissions are granted |
| `openAppSettings` | none | Opens this app's Android settings screen |
| `getThemeMode` | none | Saved `"system"`, `"light"`, or `"dark"` choice from `SharedPreferences` |
| `setThemeMode` | `{"mode": "system" \| "light" \| "dark"}` | Saves the choice in `SharedPreferences` |
| `getLanguageCode` | none | Saved language code (`"en"`, `"he"`, `"ar"`) from `SharedPreferences` |
| `setLanguageCode` | `{"code": "en" \| "he" \| "ar"}` | Saves the language choice in `SharedPreferences` |
| `getAppVersion` | none | Android version name for the drawer footer |

It also forwards `onResume`, `onPause`, and permission results to the reader so
GNSS satellite updates stop when the app is not visible and restart when it
returns.

### `ConnectivitySnapshotReader.kt`

The coordinator. `readSnapshot()` returns the top-level map with these keys,
which match the Dart models:

- `permissions` — which runtime permissions are currently granted
- `overview` — airplane mode, data saver, active networks, default data
  subscription, Android version/API level, security patch, and device feature
  support (Wi-Fi, telephony, Bluetooth, GPS, eSIM capability without reading the
  EID)
- `networkInterfaces` — OS interfaces (`wlan0`, `tun0`, `rmnet_data0`, ...)
- `wifi` — current Wi-Fi connection
- `cellular` — delegated to `CellularSnapshotReader`
- `bluetooth` — delegated to `BluetoothSnapshotReader`
- `location` — delegated to `LocationSnapshotReader`

Each section is wrapped in a safe helper so one restricted or failing section
returns `null`/empty values instead of breaking the whole refresh.

Network data (`overview` and interfaces) comes from `ConnectivityManager` and
`NetworkInterface`. Wi-Fi details come from the *active* network's
`NetworkCapabilities.transportInfo` on Android 12+, falling back to
`WifiManager.connectionInfo` on older Android or when a VPN hides it.
`readWirelessChannel`, `readWirelessBand`, `readWirelessStandard`, and
`readWirelessSecurityType` convert numeric Android constants into stable string
tokens such as `BAND_6_GHZ`, `11AX`, or `SAE`. Each network also reports
Android's estimated downstream/upstream bandwidth (`NetworkCapabilities`), which
is an estimate rather than a speed measurement.

### `CellularSnapshotReader.kt`

Reads SIM and mobile-data state using `SubscriptionManager` and
`TelephonyManager`. It never reads IMEI, IMSI, ICCID, SIM serial, or phone
number. Without `READ_PHONE_STATE` it returns an empty SIM list and
`dataEnabled = null`. Each subscription's embedded/eSIM flag comes from
`SubscriptionInfo.isEmbedded()` on Android 9+ (API 28+); on older versions the
`isEmbedded` field is `null`, so the UI shows **Not available**.

Token helpers near the bottom convert numeric constants to strings such as
`READY`, `CONNECTED`, or `LTE` / `5G NR`. On Android 10+ it also lists one signal
reading per radio technology (LTE, 5G NR, ...) from
`SignalStrength.getCellSignalStrengths()`.

### `BluetoothSnapshotReader.kt`

Reads adapter support/enabled state, already-paired (`bondedDevices`) devices,
and devices connected through supported profiles (headset, A2DP, GATT, ...).
It never starts a scan and deliberately omits hardware device addresses.

### `LocationSnapshotReader.kt`

Reads location service/provider flags, last known locations (only when a
location permission is granted, including a mock-location flag), and live GNSS
satellite counts and signal quality. GNSS updates arrive through a
`GnssStatus.Callback` that is registered only while fine location is granted and
the app is resumed. `unregisterGnssCallback()` both unregisters and clears cached
counts and signal averages.

## Dart side

### `lib/main.dart`

`AndoConnApp` is a stateful root that loads the saved theme mode, language code,
and app version through `AppSettingsService`, applies the Material 3 light/dark
themes, wires localization delegates, and hosts the dashboard page. Its
`MaterialApp.builder` wraps every route in a `Directionality` chosen from the
language code, so Hebrew and Arabic mirror the whole UI even though only English
text exists. The connectivity, external IP, and settings services are
constructor parameters with production defaults, so tests can inject fakes.

### `lib/settings/app_settings_service.dart`

Small method-channel wrapper for `getThemeMode`, `setThemeMode`,
`getLanguageCode`, `setLanguageCode`, and `getAppVersion`, using the same native
channel as the connectivity service.

### `lib/settings/language_options.dart`

The selectable languages (`LanguageOption`: stable code, native name, RTL flag),
the default code, `textDirectionForLanguageCode`, `localeForLanguageCode`, and
`availableLanguageOptions`, which filters the list against the generated
supported locales so untranslated languages are never displayed. Adding a
language later means one entry here, a matching code in `MainActivity`'s
`LANGUAGE_CODES`, and a translation ARB file.

### `lib/connectivity/connectivity_models.dart`

Plain immutable Dart classes, one per snapshot area, and `fromMap` factories
that convert the loosely typed channel map. Missing or wrongly typed fields
become `null`, empty lists, or `false`; they never throw. `PermissionSnapshot`
has small helpers such as `hasWirelessNetworkPermission`.

If you add a field on the Kotlin side, add it here and to the matching model's
`fromMap`, then include it in a widget and in `test/support/sample_snapshot.dart`.

### `lib/connectivity/connectivity_service.dart`

Thin wrapper around the `MethodChannel`: `loadSnapshot()`,
`requestPermission(group)`, and `openAppSettings()`. It returns typed models and
throws on a malformed top-level reply.

### `lib/connectivity/external_ip_service.dart`

The only code in the app that contacts the internet. `lookup()` calls the two
fixed HTTPS endpoints in parallel:

- `https://api.ipify.org?format=json` (IPv4)
- `https://api6.ipify.org?format=json` (IPv6)

It validates that each response is JSON with an `ip` string of the expected
address family. Network, HTTP, JSON, and family errors become failed results
for that family instead of exceptions. It never runs automatically.

### `lib/ui/connectivity_dashboard_page.dart`

The only stateful screen. Responsibilities:

- loads the first snapshot and shows a spinner;
- shows a load-error screen if the first snapshot fails;
- pulls to refresh or refreshes from the drawer (connectivity only, never
  external IP);
- ignores stale responses using a request generation counter;
- requests permissions (one at a time) and refreshes afterward;
- refreshes after returning from the background;
- runs the external IP lookup only when the button calls it;
- hosts the hamburger drawer for refresh, theme mode, language, and version,
  and keeps the app name in the scrolling content instead of a persistent app
  bar title.

### `lib/ui/sections/`

One file per dashboard card:

| File | Card |
| --- | --- |
| `overview_section.dart` | Overview |
| `addresses_section.dart` | Interfaces, IP & DNS (also contains `NetworkDetails`) |
| `wifi_section.dart` | Wi-Fi + location permission notices |
| `cellular_section.dart` | Cellular & SIM + phone-state notice |
| `bluetooth_section.dart` | Bluetooth + nearby-devices notice |
| `location_section.dart` | Location & GPS + location permission notices |
| `external_ip_section.dart` | External IP button, pending and result rows |

Sections receive the snapshot and callbacks from the dashboard; they do not
load data themselves.

### `lib/ui/widgets/detail_widgets.dart`

Shared visual pieces: `SectionCard` (collapsible `ExpansionTile` card),
`DetailGroup` (group heading), `DetailRow` (label + value, showing localized
"Not available" for `null`), `MutedText`, and `PermissionNotice`.
`CollapsibleDetailGroup` is a group that starts collapsed, used for up and down
network interfaces so their lists are counted but hidden until opened.
`CountedDetailGroup` wraps a list: zero or one element keeps the plain title and
stays expanded, while more than one element shows the count and starts
collapsed (Bluetooth device lists and last known locations use it).
`ZebraScope` and `applyZebraStriping` pass even/odd parity so
`DetailGroup` and `DetailRow` can apply alternating background shades at every
nesting level. Rows also make recognised labels and technical values tappable,
opening the explanation dialog from `lib/ui/glossary.dart`.

### `lib/ui/glossary.dart`

Plain-language explanations for dashboard labels and technical values (network
types such as LTE and 5G NR, Wi-Fi bands/standards/security, SIM/data states,
Bluetooth types/profiles, GNSS constellations, location terms, and address
fields). The descriptions live in `lib/l10n/app_en.arb`.

### `lib/ui/localized_values.dart`

Maps stable tokens from Kotlin (or Android) to localized strings: transports,
Wi-Fi band/standard/security, SIM state, data state, Bluetooth profile/device
type, GNSS constellation, provider names, booleans. Unknown tokens are shown
unchanged so a newly added Android value is visible instead of blank.

### `lib/ui/value_formatting.dart`

Number formatting, timestamp/time formatting via `intl`, and `joinNonEmpty`.

### `lib/l10n/app_en.arb`

All user-visible English strings. Add a key here, run `flutter gen-l10n`, and
use `AppLocalizations.of(context).yourKey`. To add another language, add
`app_<locale>.arb` in the same folder and regenerate; layouts already use
`start`/`end` and directional widgets for right-to-left support. Native-speaker
review notes for Spanish and Portuguese live in [l10n/](l10n/).

## Tests

See [TESTING.md](TESTING.md). Test helpers live in `test/support/`:
`sample_snapshot.dart` builds a realistic native map, and `fake_services.dart`
provides controllable `ConnectivityService`, `ExternalIpService`, and
`AppSettingsService` stand-ins.

## Rules of thumb when changing things

1. Native code returns tokens, not English sentences.
2. Missing data is `null` -> "Not available"; never invent a value.
3. Do not add collection of forbidden data (hardware IDs, active scans, saved
   Wi-Fi list, DNS lookups, telemetry).
4. Keep external IP endpoints hard-coded and opt-in.
5. Add or update a test for behavior you change. For Android-side behavior,
   also update the manual checklist in [TESTING.md](TESTING.md) and run it on a
   real device.
