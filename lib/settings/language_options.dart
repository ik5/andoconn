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
///
/// Only languages that also have an ARB translation are displayed; see
/// [availableLanguageOptions]. Regional variants use a code such as `pt_BR`.
const List<LanguageOption> languageOptions = <LanguageOption>[
  LanguageOption(code: 'en', nativeName: 'English', isRightToLeft: false),
  LanguageOption(code: 'he', nativeName: 'עברית', isRightToLeft: true),
  LanguageOption(code: 'ar', nativeName: 'العربية', isRightToLeft: true),
  LanguageOption(code: 'es', nativeName: 'Español', isRightToLeft: false),
  LanguageOption(code: 'ro', nativeName: 'Română', isRightToLeft: false),
  LanguageOption(
    code: 'pt',
    nativeName: 'Português (Portugal)',
    isRightToLeft: false,
  ),
  LanguageOption(
    code: 'pt_BR',
    nativeName: 'Português (Brasil)',
    isRightToLeft: false,
  ),
  LanguageOption(code: 'ru', nativeName: 'Русский', isRightToLeft: false),
  LanguageOption(code: 'uk', nativeName: 'Українська', isRightToLeft: false),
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
/// translation, so it is not offered in the selector. A generic code such as
/// `pt` matches any Portuguese locale; a regional code such as `pt_BR` needs
/// that country in the locale.
List<LanguageOption> availableLanguageOptions(
  Iterable<Locale> supportedLocales,
) {
  final List<Locale> locales = supportedLocales.toList(growable: false);
  return languageOptions
      .where(
        (option) => locales.any(
          (locale) => languageOptionMatchesLocale(option, locale),
        ),
      )
      .toList(growable: false);
}

/// Whether [option] can serve [locale], considering regional variants.
bool languageOptionMatchesLocale(LanguageOption option, Locale locale) {
  final List<String> codeParts = option.code.split('_');
  if (locale.languageCode != codeParts.first) {
    return false;
  }
  if (codeParts.length == 1) {
    return true;
  }
  return locale.countryCode?.toUpperCase() == codeParts[1];
}

/// Layout direction for the saved language choice.
TextDirection textDirectionForLanguageCode(String? code) {
  return languageOptionForCode(code).isRightToLeft
      ? TextDirection.rtl
      : TextDirection.ltr;
}

/// The Flutter locale for a saved language code (`pt_BR` -> `pt_BR`).
Locale localeForLanguageCode(String? code) {
  final List<String> codeParts = languageOptionForCode(code).code.split('_');
  if (codeParts.length > 1) {
    return Locale(codeParts[0], codeParts[1]);
  }
  return Locale(codeParts[0]);
}
