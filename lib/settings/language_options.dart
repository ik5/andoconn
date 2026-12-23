import 'package:material_ui/material_ui.dart';

/// One selectable interface language.
///
/// There are no translations yet: the app text stays English for every
/// option. The selection currently controls the layout direction and is saved
/// as configuration, so adding a translation later only needs an ARB file and
/// a new entry in [languageOptions].
class LanguageOption {
  const LanguageOption({
    required this.code,
    required this.nativeName,
    required this.isRightToLeft,
  });

  /// Stable code shared with the Android preference storage (`en`, `he`, ...).
  final String code;

  /// The language's own name, shown in the selector without translation.
  final String nativeName;

  /// Whether the interface layout should run right-to-left for this language.
  final bool isRightToLeft;
}

/// Languages offered by the drawer selector.
const List<LanguageOption> languageOptions = <LanguageOption>[
  LanguageOption(code: 'en', nativeName: 'English', isRightToLeft: false),
  LanguageOption(code: 'he', nativeName: 'עברית', isRightToLeft: true),
  LanguageOption(code: 'ar', nativeName: 'العربية', isRightToLeft: true),
];

/// Used when nothing valid has been saved yet.
const String defaultLanguageCode = 'en';

/// Returns the matching option, or the default option for an unknown code.
LanguageOption languageOptionForCode(String? code) {
  for (final LanguageOption option in languageOptions) {
    if (option.code == code) {
      return option;
    }
  }
  return languageOptions.first;
}

/// Keeps only languages that the app actually ships a localization for.
///
/// [supportedLocales] comes from `AppLocalizations.supportedLocales`, which is
/// generated from the ARB files. A language without an ARB file has no
/// translation, so it is not offered in the selector.
List<LanguageOption> availableLanguageOptions(
  Iterable<Locale> supportedLocales,
) {
  final Set<String> supportedCodes = supportedLocales
      .map((locale) => locale.languageCode)
      .toSet();
  return languageOptions
      .where((option) => supportedCodes.contains(option.code))
      .toList(growable: false);
}

/// Layout direction for the saved language choice.
TextDirection textDirectionForLanguageCode(String? code) {
  return languageOptionForCode(code).isRightToLeft
      ? TextDirection.rtl
      : TextDirection.ltr;
}
