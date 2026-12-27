# F-Droid metadata skeleton

English listing text lives in the fastlane files and the YAML template. Ask for
a separate English-language pass if those files change.

## 1. Listing metadata in this repository

Location: `fastlane/metadata/android/en-US/`

| File | Status |
| --- | --- |
| `title.txt` | `AndoConn` |
| `short_description.txt` | Present; maximum 80 characters |
| `full_description.txt` | Present; maximum 4,000 characters |
| `changelogs/1.txt` | Present for version code 1 |
| `images/icon.png` | 512×512 PNG; this is the source artwork |
| `images/phoneScreenshots/1.png` | Dark-mode overview |
| `images/phoneScreenshots/2.png` | Cellular & SIM glossary |
| `images/phoneScreenshots/3.png` | Appearance and language drawer |
| `images/featureGraphic.png` | Optional; not added |
| `video.txt` | Optional; not added |

### Icon

- Artwork: phone and Wi-Fi mark on a dark blue rounded square
- Source and listing file: `fastlane/metadata/android/en-US/images/icon.png`
- License: GPL-3.0-only with the rest of the project
- Launcher mipmaps regenerated from that file: yes

### Screenshots

1. `1.png` — main dashboard, dark mode
2. `2.png` — Cellular & SIM with glossary
3. `3.png` — navigation drawer

Private values (SIM names, IPv6 addresses) are blacked out.

Localized F-Droid listing folders are optional. `en-US` is the fallback.

## 2. Build metadata for `fdroiddata`

Copy `docs/fdroiddata/com.linesip.andoconn.yml.template` to:

```text
metadata/com.linesip.andoconn.yml
```

inside the `fdroiddata` repository. After tagging `v1.0.0`, replace
`REPLACE_AFTER_TAG` with `git rev-parse v1.0.0`.

| YAML field | Value |
| --- | --- |
| `Categories` | `Connectivity` |
| `License` | `GPL-3.0-only` |
| `AuthorName` | `ik5` |
| `SourceCode` | `https://github.com/ik5/andoconn` |
| `IssueTracker` | `https://github.com/ik5/andoconn/issues` |
| `RepoType` | `git` |
| `Repo` | `https://github.com/ik5/andoconn.git` |
| `AutoUpdateMode` | `Version` |
| `UpdateCheckMode` | `Tags` |
| `UpdateCheckData` | `pubspec.yaml\|version:\s.+\+(\d+)\|.\|version:\s(.+)\+` |
| `CurrentVersion` | `1.0.0` |
| `CurrentVersionCode` | `1` |

Do not add `Name`, `Summary`, or `Description` to the YAML when they are supplied
by the fastlane files.

### Release values

- Version name: `1.0.0`
- Version code: `1`
- Release tag: `v1.0.0` (create after this branch is committed)
- Commit hash: fill after the tag exists
- Changelog file: `changelogs/1.txt`
- Flutter: `3.50.3` from `flutter.version`

## 3. Completion checks

- [x] Listing icon is a real 512×512 PNG, not an upscale of the old Flutter logo
- [x] Screenshots are numbered sequentially without leading zeroes
- [x] Screenshots have SIM names and IPv6 addresses blacked out
- [x] Short description is at most 80 characters
- [x] Full description is at most 4,000 characters
- [x] Changelog filename matches the version code
- [ ] YAML `commit` is the full hash of the tagged release
- [x] YAML `Repo` uses public HTTPS, not SSH
- [ ] Tag `v1.0.0` exists on the public repository
