# GitHub Release APKs

GitHub Actions builds signed APKs when you push an annotated tag `v<versionName>`
that matches `pubspec.yaml`. The release description is the Fastlane changelog
for that version code: `fastlane/metadata/android/en-US/changelogs/<versionCode>.txt`.

Local `flutter run` and `flutter build apk` without `android/key.properties`
still sign with the debug key. Only the GitHub workflow (and a local build
that has `android/key.properties`) use the release keystore.

## One-time: create the release keystore

Do this on your machine, **outside** the git repository. Back up the `.jks`
file and both passwords in a place that is not GitHub and not this repo. If
you lose them, phones that already installed a GitHub APK cannot update.

`keytool` ships with the Java JDK:

```sh
keytool -genkeypair -v \
  -keystore andoconn-release.jks \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -alias andoconn
```

It asks for a keystore password, a key password, and certificate name fields
(CN, OU, O, L, ST, C). Use real values you are willing to keep. The alias in
the command is `andoconn`; if you choose another alias, use that same string
as the `ANDROID_KEY_ALIAS` secret.

Encode the file for GitHub (Linux):

```sh
base64 -w 0 andoconn-release.jks > andoconn-release.jks.base64
```

## One-time: GitHub Actions secrets

On the GitHub repository: **Settings → Secrets and variables → Actions →
New repository secret**. Create all four:

| Secret | Value |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Entire contents of `andoconn-release.jks.base64` (one line) |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password from `keytool` |
| `ANDROID_KEY_ALIAS` | `andoconn` unless you chose a different alias |
| `ANDROID_KEY_PASSWORD` | Key password from `keytool` (often the same as the keystore password) |

Delete the `.base64` file when the secret is saved. Keep the `.jks` offline.

The same keystore is the one to use later for Google Play if you want Play
and GitHub APKs to share an install on the phone. F-Droid always re-signs
with F-Droid’s key.

## Each release

1. Set `version:` in `pubspec.yaml` (`name+code`, for example `1.0.1+2`).
   Increase the number after `+` every time.
2. Write `fastlane/metadata/android/en-US/changelogs/<versionCode>.txt`
   (the number after `+`). That text becomes the GitHub Release body.
3. Commit on `main` and push.
4. Tag the commit that should be built, then push the tag:

```sh
git tag -a "v1.0.1" -m "AndoConn 1.0.1"
git push origin v1.0.1
```

The tag must be `v` plus the version **name** (`1.0.1`), not the version code.

5. The workflow `.github/workflows/release-apk.yml` runs analyze, tests, and
   `flutter build apk --release --split-per-abi`. It attaches:

   - `andoconn-<version>-arm64-v8a.apk` — most phones
   - `andoconn-<version>-armeabi-v7a.apk` — 32-bit ARM
   - `andoconn-<version>-x86_64.apk` — 64-bit x86 emulators

If tag `v1.0.0` already exists, run the workflow by hand: **Actions → Release
APK → Run workflow**, and choose the tag `v1.0.0` as the ref. The publish step
only runs when the ref is a `v*` tag.

## Checklist before tagging

- [ ] Four Actions secrets exist
- [ ] `pubspec.yaml` version name matches the tag without the `v`
- [ ] Changelog file exists for the version code
- [ ] `flutter.version` is the Flutter SDK the workflow should use
