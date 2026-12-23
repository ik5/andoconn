import 'package:andoconn/settings/language_options.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('languageOptionForCode maps known codes and defaults others', () {
    expect(languageOptionForCode('en').nativeName, 'English');
    expect(languageOptionForCode('he').nativeName, 'עברית');
    expect(languageOptionForCode('ar').nativeName, 'العربية');
    expect(languageOptionForCode('fr').code, defaultLanguageCode);
    expect(languageOptionForCode(null).code, defaultLanguageCode);
  });

  test(
    'textDirectionForLanguageCode is right-to-left for Hebrew and Arabic',
    () {
      expect(textDirectionForLanguageCode('en'), TextDirection.ltr);
      expect(textDirectionForLanguageCode('he'), TextDirection.rtl);
      expect(textDirectionForLanguageCode('ar'), TextDirection.rtl);
      expect(textDirectionForLanguageCode(null), TextDirection.ltr);
    },
  );

  test('localeForLanguageCode keeps regional variants', () {
    expect(localeForLanguageCode('en'), const Locale('en'));
    expect(localeForLanguageCode('he'), const Locale('he'));
    expect(localeForLanguageCode('pt'), const Locale('pt'));
    expect(localeForLanguageCode('pt_BR'), const Locale('pt', 'BR'));
    expect(localeForLanguageCode(null), const Locale('en'));
  });

  test('availableLanguageOptions keeps only supported locales', () {
    List<String> availableCodes(List<Locale> supportedLocales) {
      return availableLanguageOptions(supportedLocales)
          .map((LanguageOption option) => option.code)
          .toList(growable: false);
    }

    expect(availableCodes(<Locale>[Locale('en')]), <String>['en']);
    expect(availableCodes(<Locale>[Locale('en'), Locale('he')]), <String>[
      'en',
      'he',
    ]);
    expect(availableCodes(<Locale>[Locale('ar')]), <String>['ar']);
    expect(availableCodes(<Locale>[Locale('en', 'US')]), <String>['en']);
    expect(availableCodes(<Locale>[Locale('fr')]), isEmpty);
    expect(availableCodes(<Locale>[Locale('pt')]), <String>['pt']);
    expect(availableCodes(<Locale>[Locale('pt'), Locale('pt', 'BR')]), <String>[
      'pt',
      'pt_BR',
    ]);
    expect(availableCodes(<Locale>[Locale('ru'), Locale('uk')]), <String>[
      'ru',
      'uk',
    ]);
  });
}
