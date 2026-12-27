# F-Droid preparation

This page lists what is already in the repository for F-Droid and what still
needs to be done outside the repository before submitting AndoConn.

The build recipe to copy into
[fdroiddata](https://gitlab.com/fdroid/fdroiddata) is
`docs/fdroiddata/com.linesip.andoconn.yml.template`.

## Ready in the repository

- **License:** GPL-3.0-only. The full license text is in `LICENSE`, and the
  README states the same license.
- **Application ID:** `com.linesip.andoconn`, app label `AndoConn`.
- **Minimum Android:** 7.0 (API 24), declared in `android/app/build.gradle.kts`.
- **Public source:** https://github.com/ik5/andoconn
- **Version:** `1.0.0+1` in `pubspec.yaml` (version name `1.0.0`, version code
  `1`). Changelog: `fastlane/metadata/android/en-US/changelogs/1.txt`.
- **Flutter version pin:** `flutter.version` contains `3.50.3`. The F-Droid
  recipe checks out that tag from the Flutter srclib.
- **No third-party connectivity plugins:** connectivity comes from the Kotlin
  platform channel and public Android APIs.
- **No tracking, ads, or analytics.** Direct dependencies are Flutter, `intl`,
  and `material_ui` (BSD-3-Clause).
- **Launcher and listing icon:** source artwork is
  `fastlane/metadata/android/en-US/images/icon.png` (512×512 PNG, GPL-3.0-only
  with the rest of the project). Android launcher mipmaps are generated from
  that file.
- **F-Droid store metadata** under `fastlane/metadata/android/en-US/`:
  - `title.txt`
  - `short_description.txt` (max 80 characters)
  - `full_description.txt`
  - `changelogs/1.txt`
  - `images/icon.png`
  - `images/phoneScreenshots/1.png`, `2.png`, `3.png`
- **Documentation:** build, install, test, debug, architecture, and bug-fix
  examples live in this `docs/` folder and are linked from `README.md`.

## Still needed before an inclusion request

1. **Commit the listing files and icon mipmaps**, then create and push an
   annotated tag such as `v1.0.0` on that commit.
2. **Fill `commit:` in the YAML template** with the full hash of the tagged
   commit (`git rev-parse v1.0.0`).
3. **Copy the YAML** to `metadata/com.linesip.andoconn.yml` in a fork of
   fdroiddata and open a merge request. Do not put `Name`, `Summary`, or
   `Description` in the YAML; F-Droid reads those from fastlane.
4. **On a fresh clone of the tagged commit**, confirm:

   ```sh
   flutter pub get --enforce-lockfile
   flutter gen-l10n
   flutter analyze
   flutter test
   flutter build apk --release
   ```

   The APK version must match `pubspec.yaml` (`1.0.0`, version code `1`).

## Release signing notes

`android/app/build.gradle.kts` still uses the Flutter template's debug signing
configuration for release builds. That is fine for local builds and for F-Droid,
which signs the APK with its own key. If you also publish APKs directly, set up
your own release keystore outside the repository (never commit keys or
`key.properties`) and change the release signing configuration at that time.

## What reviewers will check

- The app matches its description and is read-only.
- Permissions in `AndroidManifest.xml` are limited and explained:
  `ACCESS_NETWORK_STATE`, `ACCESS_WIFI_STATE`, `ACCESS_FINE_LOCATION`,
  `ACCESS_COARSE_LOCATION`, `READ_PHONE_STATE`, `BLUETOOTH_CONNECT`,
  `BLUETOOTH` (max SDK 30), and `INTERNET` (only for the explicit external IP
  button).
- No forbidden collection: no IMEI/IMSI/ICCID/SIM serial/phone number, no
  hardware MAC/BSSID/Bluetooth addresses, no active scans, no saved Wi-Fi list,
  no DNS lookups, no sockets/port scans, no VPN identification, no usage
  counters, no telemetry.
- External IP requests go only to `api.ipify.org` / `api6.ipify.org` and only
  when the button is pressed.
- Builds using Flutter `3.50.3` from `flutter.version` and a current Android
  SDK.

## Anti-features

The app should not need F-Droid anti-feature labels: it has no ads, no tracking,
no paid features, and no non-free dependencies. The opt-in external IP lookup
is a user-initiated network request to an external service; it is described
plainly in the app and README, and does not happen automatically. If F-Droid
review asks about it, point to `lib/connectivity/external_ip_service.dart` and
`lib/ui/sections/external_ip_section.dart`.
