import 'package:andoconn/l10n/generated/app_localizations.dart';
import 'package:andoconn/ui/value_formatting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('formatDecimal', () {
    test('formats with a fixed number of fraction digits', () {
      expect(formatDecimal(51.5074, fractionDigits: 6), '51.507400');
      expect(formatDecimal(-0.1278, fractionDigits: 6), '-0.127800');
      expect(formatDecimal(1.2345, fractionDigits: 2), '1.23');
      expect(formatDecimal(2.0, fractionDigits: 1), '2.0');
    });

    test('returns null when the value is missing', () {
      expect(formatDecimal(null, fractionDigits: 2), isNull);
    });
  });

  group('joinNonEmpty', () {
    test('joins non-blank strings with the requested separator', () {
      expect(
        joinNonEmpty(<String?>['one', null, '', '  ', 'two', 'three'], '\n'),
        'one\ntwo\nthree',
      );
      expect(joinNonEmpty(<String?>['a', 'b'], ', '), 'a, b');
    });

    test('returns null when no value is present', () {
      expect(joinNonEmpty(<String?>[], ', '), isNull);
      expect(joinNonEmpty(<String?>[null, '', '   '], ', '), isNull);
    });
  });

  testWidgets('date and time formatters use the active localization', (
    WidgetTester tester,
  ) async {
    late BuildContext capturedContext;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (BuildContext context) {
            capturedContext = context;
            return const SizedBox.shrink();
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(formatTimestamp(capturedContext, null), isNull);
    final String? fixTime = formatTimestamp(capturedContext, 1700000000000);
    expect(fixTime, isNotNull);
    expect(fixTime, contains('2023'));

    final String refreshedTime = formatLocalizedTime(
      capturedContext,
      DateTime(2024, 2, 3, 4, 5, 6),
    );
    expect(refreshedTime, isNotEmpty);
    expect(refreshedTime, contains('4:05:06'));
  });
}
