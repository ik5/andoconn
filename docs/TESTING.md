# Testing

AndoConn has automated tests for the Dart/Flutter side and a manual checklist
for the Android side.

## Run the automated tests

From the project root:

```sh
flutter gen-l10n   # only needed if lib/l10n/app_en.arb changed
flutter analyze
flutter test
```

`flutter test` needs no phone, no Android SDK emulator, and no internet. All
native channel calls and HTTP requests are faked inside the tests.

Useful variations:

```sh
# One file
flutter test test/connectivity_models_test.dart

# One group or test name containing some words
flutter test --plain-name "external IP"

# Stop at the first failure
flutter test --fail-fast

# Show more output while debugging a widget test
flutter test test/widget_test.dart -r expanded
```

## What each test file covers

| File | What it tests |
| --- | --- |
| `test/connectivity_models_test.dart` | Parsing a complete native snapshot map, safe defaults for an empty map, ignoring wrong types without throwing, ordering of lists, permission helper getters. |
| `test/connectivity_service_test.dart` | The Dart method channel wrapper: method names, arguments, non-string map keys, non-map replies, permission result defaults, opening settings. Uses a mock channel handler. |
| `test/app_settings_service_test.dart` | Theme-mode token mapping, saving each mode, language code mapping/saving, and reading the native app version through a mock channel handler. |
| `test/language_options_test.dart` | Language lookup and default fallback, RTL/LTR direction per code, and availability filtering against supported locales (English-only, Hebrew added, Arabic only, regional locale, unsupported locale). |
| `test/detail_widgets_test.dart` | Zebra parity gives even and odd detail rows different background colors. |
| `test/localized_values_test.dart` | Every token mapping (transports, Wi-Fi bands/standards/security, SIM type/data states, Bluetooth profiles/types, GNSS constellations, providers) plus unknown tokens and `null`. |
| `test/value_formatting_test.dart` | Decimal formatting, joining non-empty lines, timestamp and refresh-time formatting with the active localization. |
| `test/external_ip_service_test.dart` | The fixed IPv4/IPv6 endpoints and headers, separate family failures, wrong-family addresses, bad JSON shapes, thrown network errors. Uses `HttpOverrides` with a fake HTTP client, so the real service runs unchanged. |
| `test/widget_test.dart` | Full dashboard rendering, scrolling app title, drawer refresh action, drawer theme selection/saved mode/version, language list limited to translated languages plus RTL/LTR switching and saved-language fallback with injected locales, tap-to-explain labels and values, up/down interface subgroups collapsed/expanded, multi-entry group counting and collapsing, collapse/expand, pull-to-refresh, load error + recovery, permission notices and actions for location/phone/Bluetooth, older Android without Bluetooth permission, failed permission request, external IP button-only behavior, IPv6-only failure, failed/exception/pending external IP states, lifecycle resume refresh, empty snapshot empty states. |

Shared test helpers:

- `test/support/sample_snapshot.dart` — a realistic native map. Change or
  remove fields to simulate different Android versions or permission states.
- `test/support/fake_services.dart` — `FakeConnectivityService` (tracks load
  count, permission groups, settings opens; can throw or return chosen
  snapshots) and `FakeExternalIpService` (tracks lookups; can return a result,
  throw, or wait on a `Completer`).

## What the automated tests do NOT cover

- Real Android APIs and the Kotlin code. There is no instrumented Android test
  setup in this repository, and tests here do not execute the `android/` code.
- Real permission dialogs, real GNSS hardware, real Wi-Fi/Bluetooth/SIM data.
- Real Android `SharedPreferences` persistence and package-manager version
  lookup (the Dart side is tested with a mocked channel; check persistence in
  the manual checklist).
- Real `ipify.org` responses (only HTTP behavior is tested with fakes).

The Kotlin bug fixes in [BUG_FIX_EXAMPLES.md](BUG_FIX_EXAMPLES.md) are verified
by code inspection and must also be checked with the manual checklist below.

## Manual device test checklist

Use a real Android phone (Android 7 through the latest you have). Install a
fresh debug build with `flutter run -d <device-id>` or
`flutter build apk --debug && adb install -r build/app/outputs/flutter-apk/app-debug.apk`.
Do this on a phone with Wi-Fi, a SIM or eSIM (if testing cellular), location,
and Bluetooth available. Some rows need other conditions noted below.

### Basic UI

- [ ] App opens without crashing; a smaller **AndoConn** title sits at the top of
      the scrolling content and scrolls away when you scroll down.
- [ ] The three-line menu opens a drawer with **System default / Light / Dark**
      and the app version at the bottom. Choosing a mode applies it, closes the
      drawer, and survives closing and reopening the app. Menu options match the
      system light/dark setting when **System default** is selected.
- [ ] The drawer also has a **Language** list. It shows only languages that
      have translations: today that means **English** only, with no Hebrew or
      Arabic entry. Once a translation ARB file is added, its language appears
      here; choosing a right-to-left one (עברית or العربية) mirrors the layout
      (drawer, cards, rows, dialogs) and choosing English restores
      left-to-right. The choice survives closing and reopening the app.
- [ ] Detail labels and technical values (for example LTE, 5G NR, Wi-Fi
      standard, security, SIM state) are underlined; tapping one opens a dialog
      with a plain-language explanation, and **Close** dismisses it.
- [ ] Groups and the rows inside them show alternating background shades so
      even and odd lines are distinct in both light and dark modes.
- [ ] All seven cards are visible when scrolling: Overview, Interfaces IP &
      DNS, Wi-Fi, Cellular & SIM, Bluetooth, Location & GPS, External IP.
- [ ] Each card starts expanded; tapping its title collapses it; tapping again
      expands it.
- [ ] Dark mode: enable system dark theme (or toggle developer setting) and
      reopen; all text remains readable.
- [ ] Rotate the phone / change font size (large font): rows wrap, no overflow
      error stripes.
- [ ] Pull down at the top of the list shows the refresh spinner and updates
      **Last refreshed**.
- [ ] Turn on airplane mode and pull to refresh: Overview updates. Turn it off
      and refresh: values come back.

### Overview and Interfaces, IP & DNS

- [ ] Default network shows the active transport(s) (Wi-Fi or Cellular, etc.),
      interface name, local addresses, routes, DNS servers, search domains, and
      Android's estimated downstream/upstream bandwidth in kbps.
- [ ] Overview shows the Android version, API level, and security patch of the
      device. **Device features** lists Wi-Fi/cellular/Bluetooth/GPS hardware and
      eSIM capability (eSIM shows **Not available** below Android 9). On a
      device without a feature, its rows elsewhere stay unavailable.
- [ ] Toggle Data Saver (if available on the device) and refresh: row updates.
- [ ] With Wi-Fi off and mobile data on, show a cellular network; with both on,
      both networks appear (default marked first) and default data SIM matches
      Settings.
- [ ] Private DNS: set Private DNS to a hostname in Android settings and
      refresh; private DNS active = Yes and hostname shown. Set to Off/Automatic
      and refresh; fields update.
- [ ] With a VPN active (if you have one configured), VPN transport/interface
      appears; app never performs port scans or identifies VPN software.
- [ ] Up interfaces appear under **Network interfaces (N)**, collapsed by
      default, and expand on tap.
- [ ] Down interfaces (for example `dummy0` or `rmnet_*` that are not up) are not
      mixed into the main interface list: they appear under **Down network
      interfaces (N)**, which starts collapsed, and expand on tap.
- [ ] Open the hamburger menu, tap **Refresh**: the drawer closes and the
      snapshot reloads (same effect as pull-to-refresh).

### Wi-Fi and bug-fix check 1

- [ ] With Wi-Fi on and precise location granted: Wi-Fi card shows SSID, signal
      dBm, frequency, band, channel, link speed, and (on newer Android) standard
      and security type.
- [ ] On Android 12+, while connected to Wi-Fi under a VPN (if available), Wi-Fi
      details still match the actual Wi-Fi network (this exercises the active
      network lookup fix).
- [ ] Deny location (use **Open settings** to set Location permission to "Don't
      allow"), reopen and refresh: Wi-Fi card shows permission notices and
      **Not available** for restricted rows, SSID hidden. Grant precise location
      with **Grant permission**: Wi-Fi details appear.
- [ ] Approximate location only: Wi-Fi card shows a "Precise location permission
      is required" notice and SSID is not shown.

### Wi-Fi band and bug-fix check 2

- [ ] On a 6 GHz network (Wi-Fi 6E/7 router) or by reading the reader tests on
      a device: band shows **6 GHz**, not 5 GHz. (On 5 GHz it shows 5 GHz; on
      2.4 GHz it shows 2.4 GHz.)
- [ ] Channel and frequency look consistent with the band.

### Cellular & SIM and bug-fix check 4

- [ ] With **Don't allow** phone permission: Cellular card shows the phone-state
      notice, **Not available** / empty SIM state, and **Grant permission**.
- [ ] Tap **Grant permission**, allow it: SIM entry appears with carrier,
      MCC/MNC, slot, SIM type, SIM state, network types, data state, signal
      strength (dBm on Android 10+), and a per-technology signal list.
- [ ] On Android 10+ with a 5G phone: **Signal strengths** lists separate LTE
      and 5G NR readings; tapping a technology name explains it.
- [ ] On Android 9+ with a physical SIM: SIM type shows **Physical SIM**. With
      an active eSIM profile: it shows **eSIM** (compare with Settings → SIMs).
- [ ] On Android 7–8.1 (API 24–27): SIM type shows **Not available**, and the
      app does not crash.
- [ ] On a dual-SIM phone with physical SIM and eSIM: both appear as separate
      entries; the default data SIM is marked; default data subscription in
      Overview matches.
- [ ] Toggle mobile data off/on and refresh: data enabled/data state update.
- [ ] On a SIM-less device or emulator (if available): app does not crash; SIM
      rows show unavailable/empty state.

### Bluetooth

- [ ] With Bluetooth on and (Android 12+) nearby devices permission denied:
      Bluetooth card shows the permission notice and no device lists; tap
      **Grant permission** and allow: bonded and connected devices appear.
- [ ] On Android 11 or lower: no permission notice; paired devices appear.
- [ ] Pair/connect a headset or similar device: it appears under connected
      devices with its profile name. No Bluetooth address is shown anywhere.
- [ ] With more than one bonded or connected device: the group title shows the
      count (for example **Bonded devices (2)**) and starts collapsed; tapping
      it reveals the entries. A single entry stays expanded without a count.
- [ ] Turn Bluetooth off and refresh: enabled shows No, device lists empty or
      unavailable as appropriate.

### Location & GPS and bug-fix check 3

- [ ] With location permission denied: Location card shows the permission
      notice; last known fixes and GNSS counts are unavailable, not stale.
- [ ] Grant precise location outdoors, wait 10–20 seconds: GNSS satellite count,
      used-in-fix count, constellations, and average C/N0 appear.
- [ ] If a mock-location app is active: the fix shows **Mock location: Yes**;
      with real hardware it shows **No**.
- [ ] Write down the counts. Press Home, revoke location permission in Android
      settings (or turn off the app's location in settings), and reopen the app:
      satellite rows must show **Not available**, not the old counts. (This is
      the stale-GNSS fix.)
- [ ] Grant location again and return: counts repopulate while app is in
      foreground; when you switch to another app and come back, counts refresh.
- [ ] Turn phone Location off in quick settings and refresh: location enabled =
      No, provider flags update.

### External IP

- [ ] On a fresh launch, External IP shows **Not checked yet** and makes no
      request until you press the button.
- [ ] Pull-to-refresh never changes the External IP result and never triggers a
      lookup.
- [ ] Press **Check external IP** on a normal Wi-Fi or mobile connection: button
      shows **Checking external IP…** and is disabled, then IPv4 and/or IPv6
      address appears. Compare with a web browser check.
- [ ] On IPv4-only mobile network: IPv4 appears; IPv6 row shows
      **Unavailable — no IPv6 connection or request failed**.
- [ ] Enable airplane mode and press **Check external IP**: both rows show
      **Request failed**; button becomes usable again.
- [ ] Toggle airplane mode off, press again: lookup can succeed again.

### Settings and lifecycle

- [ ] Tap **Open settings** in a permission notice: Android's app info/settings
      screen opens. Change a permission, press Back: dashboard refreshes
      automatically.
- [ ] Background the app during a long period, change network (e.g., turn Wi-Fi
      off), return: dashboard refreshes on resume.
- [ ] There is no configuration switch, no data reset button, no hidden
      developer menu, and no background notification.

### Quick final check of privacy limits

- [ ] No BSSID, hardware MAC address, Bluetooth device address, IMEI, IMSI,
      ICCID, SIM serial, phone number, saved Wi-Fi list, open ports, VPN vendor
      name, or per-app usage appears anywhere.
- [ ] No traffic is sent except when you press **Check external IP** (you can
      verify with a network monitor if desired).

## Testing on an emulator (optional)

An Android emulator works for most UI, permission, lifecycle, and network rows,
but it has no eSIM/eUICC, GNSS satellites, or Bluetooth hardware, and its
virtual SIM is not a real carrier subscription, so those sections will show
empty/unavailable values. Testing eSIM detection requires a real eSIM-capable
phone. The API level of the emulator determines which version-specific rows
exist (for example create Android 12+ to test `BLUETOOTH_CONNECT`). Testing the
four bug scenarios (active network under VPN, 6 GHz Wi-Fi, GNSS revoke,
telephony lookup under restricted settings) is most reliable on real hardware;
emulator limitations should be noted rather than treated as app failures.
