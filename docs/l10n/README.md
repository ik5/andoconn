# Localization review notes

The live UI strings are the ARB files in `lib/l10n/`. The notes in this folder
are native-speaker reviews of those files: why wording changed, not the strings
the app loads.

| Locale | ARB | Review |
| --- | --- | --- |
| Spanish | [`lib/l10n/app_es.arb`](../../lib/l10n/app_es.arb) | [es-review.md](es-review.md) |
| European Portuguese | [`lib/l10n/app_pt.arb`](../../lib/l10n/app_pt.arb) | [pt-PT-review.md](pt-PT-review.md) |
| Brazilian Portuguese | [`lib/l10n/app_pt_BR.arb`](../../lib/l10n/app_pt_BR.arb) | [pt-BR-review.md](pt-BR-review.md) |

English remains the template: [`lib/l10n/app_en.arb`](../../lib/l10n/app_en.arb).
After editing any ARB file, run `flutter gen-l10n`.
