import 'package:andoconn/l10n/generated/app_localizations.dart';
import 'package:andoconn/ui/widgets/detail_widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('DetailRow alternates its background with zebra parity', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const Scaffold(
          body: Column(
            children: <Widget>[
              ZebraScope(
                isOdd: false,
                child: DetailRow(label: 'Even label', value: 'Even value'),
              ),
              ZebraScope(
                isOdd: true,
                child: DetailRow(label: 'Odd label', value: 'Odd value'),
              ),
            ],
          ),
        ),
      ),
    );

    final List<Color?> colors = tester
        .widgetList<Container>(
          find.descendant(
            of: find.byType(DetailRow),
            matching: find.byType(Container),
          ),
        )
        .map((Container container) {
          final Decoration? decoration = container.decoration;
          return decoration is BoxDecoration ? decoration.color : null;
        })
        .toList(growable: false);

    expect(colors, hasLength(2));
    expect(colors[0], isNot(colors[1]));
  });
}
