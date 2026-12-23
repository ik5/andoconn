# F-Droid preparation

This page lists what is already in the repository for F-Droid and what still
needs to be done outside the repository before submitting AndoConn.

## Ready in the repository

- **License:** GPL-3.0-only. The full license text is in `LICENSE`, and the
  README states the same license.
- **Application ID:** `com.linesip.andoconn`, app label `AndoConn`.
- **Minimum Android:** 7.0 (API 24), declared in `android/app/build.gradle.kts`.
- **No third-party connectivity plugins:** connectivity comes from the Kotlin
  platform channel and public Android APIs, so there is no proprietary or
  unmaintained plugin dependency for F-Droid reviewers to check.
- **No tracking, ads, or analytics.**
- **F-Droid store metadata** under `fastlane/metadata/android/en-US/`:
  - `title.txt`
  - `short_description.txt` (max 80 characters)
  - `full_description.txt`
  - `changelogs/1.txt`
- **Documentation:** build, install, test, debug, architecture, and bug-fix
  examples live in this `docs/` folder and are linked from `README.md`.
- **Fastlane metadata structure** is the standard layout F-Droid reads. Adding
  another locale means adding another `<locale>/` folder with the same files.

## Still needed before an inclusion request

These are not code bugs, but they block a submission:

1. **Publish the source in a public Git repository.** F-Droid builds from
   source at a tagged version. The working repository here has no commits or
   remote yet. Create a repository (for example on Codeberg, GitLab, GitHub, or
   a self-hosted service), commit the source, and create a version tag such as
   `v1.0.0`.
2. **Add a version and changelog entry.** Set `version:` in `pubspec.yaml` (for
   example `1.0.0+1`) and make sure
   `fastlane/metadata/android/en-US/changelogs/1.txt` corresponds to version
   code `1`. Each new version code needs a matching `<versionCode>.txt`
   changelog file when updating.
3. **Replace the launcher icon.** The project currently uses the default Flutter
   template icon. Create a distinct icon, generate Android mipmaps, and include
   the source asset in the repository so the license covers it.
4. **Take screenshots.** F-Droid expects phone screenshots (usually at least two;
   PNG, portrait, no status bar secrets). Do not include real SSID names,
   carrier account details, phone numbers, or precise location in screenshots.
5. **Check the build from a clean checkout.** On a fresh clone, run:

   ```sh
   flutter pub get
   flutter gen-l10n
   flutter analyze
   flutter test
   flutter build apk --release
   ```

   Confirm the built APK version matches the tag and `pubspec.yaml`.
6. **Verify dependencies and licenses.** Check `pubspec.lock` for packages used
   by the app. The app currently depends on Flutter, `intl`, and `material_ui`
   (plus transitive Flutter/Dart packages). Confirm they are FOSS-compatible
   and note any non-code assets and their licenses.
7. **Submit an inclusion request** following F-Droid's current instructions
   (usually an issue in the F-Droid/RFP tracker with repository URL, tag,
   license, description, and metadata confirmation). Keep the app ID, signing,
   and upstream repository URL available for updates.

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
- Builds reproducibly using the documented Flutter version and Android SDK.

## Anti-features

The app should not need F-Droid anti-feature labels: it has no ads, no tracking,
no paid features, and no non-free dependencies. The opt-in external IP lookup
is a user-initiated network request to an external service; it is described
plainly in the app and README, and does not happen automatically. If F-Droid
review asks about it, point to `lib/connectivity/external_ip_service.dart` and
`lib/ui/sections/external_ip_section.dart`.
