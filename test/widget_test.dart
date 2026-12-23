import 'dart:async';

import 'package:andoconn/connectivity/connectivity_models.dart';
import 'package:andoconn/connectivity/external_ip_service.dart';
import 'package:andoconn/l10n/generated/app_localizations.dart';
import 'package:andoconn/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support/fake_services.dart';
import 'support/sample_snapshot.dart';

Future<void> _pumpApp(
  WidgetTester tester, {
  required FakeConnectivityService connectivityService,
  FakeExternalIpService? externalIpService,
  FakeAppSettingsService? appSettingsService,
  List<Locale> supportedLocales = AppLocalizations.supportedLocales,
}) async {
  await tester.pumpWidget(
    AndoConnApp(
      connectivityService: connectivityService,
      externalIpService: externalIpService ?? FakeExternalIpService(),
      appSettingsService: appSettingsService ?? FakeAppSettingsService(),
      supportedLocales: supportedLocales,
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  final Finder scrollable = find.byType(Scrollable).first;
  await tester.scrollUntilVisible(finder, 250, scrollable: scrollable);
  await tester.ensureVisible(finder.first);
  await tester.pumpAndSettle();
}

Future<void> _scrollToText(WidgetTester tester, String text) {
  return _scrollTo(tester, find.text(text));
}

Future<void> _pullToRefresh(WidgetTester tester) async {
  final RefreshIndicatorState refreshState = tester.state(
    find.byType(RefreshIndicator),
  );
  unawaited(refreshState.show());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('renders every dashboard section and its key values', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService();
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    expect(find.text('AndoConn'), findsOneWidget);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Airplane mode'), findsOneWidget);
    expect(find.text('Android version'), findsOneWidget);
    expect(find.text('15'), findsOneWidget);
    await _scrollToText(tester, 'eSIM capable');
    expect(find.text('eSIM capable'), findsOneWidget);
    expect(connectivityService.loadCount, 1);
    expect(externalIpService.lookupCount, 0);

    await _scrollToText(tester, 'Interfaces, IP & DNS');
    expect(find.text('192.168.1.23/24'), findsOneWidget);
    expect(find.text('192.168.1.1'), findsWidgets);
    expect(find.text('lan'), findsOneWidget);
    expect(find.text('wlan0'), findsWidgets);
    await _scrollToText(tester, 'Downstream bandwidth (kbps)');
    expect(find.text('866000'), findsOneWidget);
    expect(find.text('433000'), findsOneWidget);

    await _scrollToText(tester, 'Wi-Fi standard');
    expect(find.text('Home Wi-Fi'), findsOneWidget);
    expect(find.text('5 GHz'), findsOneWidget);
    expect(find.text('802.11ac (Wi-Fi 5)'), findsOneWidget);
    expect(find.text('WPA3-Personal (SAE)'), findsOneWidget);
    expect(find.text('433'), findsWidgets);

    await _scrollToText(tester, 'SIM slot 1');
    expect(find.text('Example Mobile'), findsWidgets);
    expect(find.text('Physical SIM'), findsOneWidget);
    expect(find.text('5G NR'), findsWidgets);
    expect(find.text('LTE'), findsWidgets);
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('Ready'), findsOneWidget);
    await _scrollToText(tester, 'Signal strengths');
    expect(find.text('-85 dBm'), findsOneWidget);
    expect(find.text('-95 dBm'), findsOneWidget);

    await _scrollToText(tester, 'Connected devices');
    expect(find.text('Bonded devices'), findsOneWidget);
    expect(find.text('Example Headphones'), findsWidgets);
    expect(find.text('Classic'), findsOneWidget);
    expect(find.text('A2DP'), findsOneWidget);

    await _scrollToText(tester, 'GNSS / satellites');
    expect(find.text('51.507400'), findsOneWidget);
    expect(find.text('-0.127800'), findsOneWidget);
    expect(find.text('GPS: 6\nGalileo: 6'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('8'), findsOneWidget);
    await _scrollToText(tester, 'Average signal (C/N0 dB-Hz)');
    expect(find.text('31.5'), findsOneWidget);
    await _scrollToText(tester, 'Mock location');
    expect(find.text('Mock location'), findsOneWidget);

    await _scrollToText(tester, 'External IP');
    expect(find.text('Not checked yet'), findsOneWidget);
  });

  testWidgets('labels an embedded subscription as eSIM', (
    WidgetTester tester,
  ) async {
    final Map<String, Object?> map = sampleSnapshotMap();
    final Map<String, Object?> cellular =
        map['cellular']! as Map<String, Object?>;
    final List<Map<String, Object?>> sims =
        cellular['sims']! as List<Map<String, Object?>>;
    sims.single['isEmbedded'] = true;

    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(
        snapshot: ConnectivitySnapshot.fromMap(map),
      ),
    );

    await _scrollToText(tester, 'SIM type');
    expect(find.text('eSIM'), findsOneWidget);
  });

  testWidgets('only queries external IP after the button is pressed', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService();
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    expect(externalIpService.lookupCount, 0);
    await _scrollToText(tester, 'Check external IP');
    await tester.tap(find.text('Check external IP'));
    await tester.pumpAndSettle();

    expect(externalIpService.lookupCount, 1);
    await _scrollToText(tester, '203.0.113.10');
    expect(find.text('203.0.113.10'), findsOneWidget);
    expect(find.text('2001:db8::10'), findsOneWidget);
  });

  testWidgets('pull-to-refresh reloads connectivity data without external IP', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService();
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    final Map<String, Object?> updatedMap = sampleSnapshotMap();
    final Map<String, Object?> updatedWifi =
        updatedMap['wifi']! as Map<String, Object?>;
    updatedWifi['networkName'] = 'Cafe Wi-Fi';
    connectivityService.snapshot = ConnectivitySnapshot.fromMap(updatedMap);

    await _pullToRefresh(tester);

    expect(connectivityService.loadCount, 2);
    expect(externalIpService.lookupCount, 0);
    expect(find.textContaining('Last refreshed:'), findsOneWidget);
    await _scrollToText(tester, 'Cafe Wi-Fi');
    expect(find.text('Cafe Wi-Fi'), findsOneWidget);
  });

  testWidgets('pull-to-refresh recovers after the initial load fails', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
      loadError: Exception('snapshot failure'),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    expect(find.text('Could not read device information.'), findsOneWidget);
    expect(find.text('Overview'), findsNothing);

    connectivityService.loadError = null;
    await _pullToRefresh(tester);

    expect(connectivityService.loadCount, 2);
    expect(find.text('Could not read device information.'), findsNothing);
    expect(find.text('Overview'), findsOneWidget);
  });

  testWidgets('shows a load error when the native snapshot fails', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
      loadError: Exception('snapshot failure'),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    expect(find.text('Could not read device information.'), findsOneWidget);
  });

  testWidgets('sections collapse and expand when their title is tapped', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    expect(find.text('Airplane mode'), findsOneWidget);
    await tester.tap(find.text('Overview'));
    await tester.pumpAndSettle();
    expect(find.text('Airplane mode'), findsNothing);

    await tester.tap(find.text('Overview'));
    await tester.pumpAndSettle();
    expect(find.text('Airplane mode'), findsOneWidget);
  });

  testWidgets('denied location permission shows notices and can be requested', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: false,
      ),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    await _scrollToText(
      tester,
      'Location permission is required to read Wi-Fi connection details.',
    );
    expect(
      find.text(
        'Location permission is required to read Wi-Fi connection details.',
      ),
      findsOneWidget,
    );
    final Finder permissionButton = find.text('Grant permission').first;
    await tester.ensureVisible(permissionButton);
    await tester.pumpAndSettle();
    await tester.tap(permissionButton);
    await tester.pumpAndSettle();

    expect(connectivityService.requestedPermissionGroups, <String>['location']);
    expect(connectivityService.loadCount, 2);

    await _scrollToText(
      tester,
      'Location permission is required for device location details.',
    );
    expect(
      find.text('Location permission is required for device location details.'),
      findsOneWidget,
    );
    expect(find.text('Grant permission'), findsOneWidget);
  });

  testWidgets('approximate location shows precise-location notices', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: true,
      ),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    await _scrollToText(
      tester,
      'Precise location permission is required for the Wi-Fi network name.',
    );
    expect(
      find.text(
        'Precise location permission is required for the Wi-Fi network name.',
      ),
      findsOneWidget,
    );
    await _scrollToText(
      tester,
      'Precise location permission is required for GNSS satellite details.',
    );
    expect(
      find.text(
        'Precise location permission is required for GNSS satellite details.',
      ),
      findsOneWidget,
    );
  });

  testWidgets(
    'denied phone-state permission requests access and opens settings',
    (WidgetTester tester) async {
      final Map<String, Object?> map = sampleSnapshotMap(
        phoneStateGranted: false,
      );
      final Map<String, Object?> cellular =
          map['cellular']! as Map<String, Object?>;
      cellular['dataEnabled'] = null;
      cellular['sims'] = <Map<String, Object?>>[];
      final FakeConnectivityService connectivityService =
          FakeConnectivityService(snapshot: ConnectivitySnapshot.fromMap(map));
      await _pumpApp(tester, connectivityService: connectivityService);

      await _scrollToText(
        tester,
        'Phone state permission is required for SIM and cellular details.',
      );
      expect(find.text('No SIM information available'), findsOneWidget);

      final Finder openSettingsButton = find.text('Open settings').first;
      await tester.ensureVisible(openSettingsButton);
      await tester.tap(openSettingsButton);
      await tester.pumpAndSettle();
      expect(connectivityService.openSettingsCount, 1);

      final Finder grantButton = find.text('Grant permission').first;
      await tester.ensureVisible(grantButton);
      await tester.tap(grantButton);
      await tester.pumpAndSettle();

      expect(connectivityService.requestedPermissionGroups, <String>[
        'phoneState',
      ]);
      expect(connectivityService.loadCount, 2);
    },
  );

  testWidgets('denied Bluetooth permission hides device lists until granted', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(bluetoothConnectGranted: false),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    await _scrollToText(
      tester,
      'Nearby devices permission is required for Bluetooth details.',
    );
    expect(find.text('Bonded devices'), findsNothing);
    final Finder grantButton = find.text('Grant permission').first;
    await tester.ensureVisible(grantButton);
    await tester.tap(grantButton);
    await tester.pumpAndSettle();

    expect(connectivityService.requestedPermissionGroups, <String>[
      'bluetoothConnect',
    ]);
    expect(connectivityService.loadCount, 2);
  });

  testWidgets('older Android without Bluetooth permission shows device lists', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(
        bluetoothConnectGranted: false,
        bluetoothConnectRequired: false,
      ),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    await _scrollToText(tester, 'Connected devices');
    expect(
      find.text('Nearby devices permission is required for Bluetooth details.'),
      findsNothing,
    );
    expect(find.text('Bonded devices'), findsOneWidget);
    expect(find.text('A2DP'), findsOneWidget);
  });

  testWidgets('a failed permission request still reloads the snapshot', (
    WidgetTester tester,
  ) async {
    final Map<String, Object?> map = sampleSnapshotMap(
      phoneStateGranted: false,
    );
    final Map<String, Object?> cellular =
        map['cellular']! as Map<String, Object?>;
    cellular['sims'] = <Map<String, Object?>>[];
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: ConnectivitySnapshot.fromMap(map),
    )..permissionRequestError = Exception('permission prompt failed');
    await _pumpApp(tester, connectivityService: connectivityService);

    await _scrollToText(
      tester,
      'Phone state permission is required for SIM and cellular details.',
    );
    final Finder grantButton = find.text('Grant permission').first;
    await tester.ensureVisible(grantButton);
    await tester.tap(grantButton);
    await tester.pumpAndSettle();

    expect(connectivityService.requestedPermissionGroups, <String>[
      'phoneState',
    ]);
    expect(connectivityService.loadCount, 2);
    expect(find.text('Overview'), findsNothing);
  });

  testWidgets('external IP lookup shows IPv6 unavailable on IPv4 success', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService(
      result: const ExternalIpLookupResult(
        ipv4Address: '198.51.100.7',
        ipv6Address: null,
        ipv4Failed: false,
        ipv6Failed: true,
      ),
    );
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    await _scrollToText(tester, 'Check external IP');
    await tester.tap(find.text('Check external IP'));
    await tester.pumpAndSettle();
    await _scrollToText(tester, '198.51.100.7');

    expect(find.text('198.51.100.7'), findsOneWidget);
    expect(
      find.text('Unavailable — no IPv6 connection or request failed'),
      findsOneWidget,
    );
  });

  testWidgets('external IP failure shows result rows and keeps button usable', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService(
      result: const ExternalIpLookupResult(
        ipv4Address: null,
        ipv6Address: null,
        ipv4Failed: true,
        ipv6Failed: true,
      ),
    );
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    await _scrollToText(tester, 'Check external IP');
    await tester.tap(find.text('Check external IP'));
    await tester.pumpAndSettle();
    await _scrollToText(tester, 'Request failed');

    expect(find.text('Request failed'), findsOneWidget);
    expect(
      find.text('Unavailable — no IPv6 connection or request failed'),
      findsOneWidget,
    );
    expect(find.text('Check external IP'), findsOneWidget);
  });

  testWidgets('external IP exception is shown as a failed lookup', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final FakeExternalIpService externalIpService = FakeExternalIpService(
      lookupError: Exception('lookup threw'),
    );
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    await _scrollToText(tester, 'Check external IP');
    await tester.tap(find.text('Check external IP'));
    await tester.pumpAndSettle();
    await _scrollToText(tester, 'Request failed');

    expect(externalIpService.lookupCount, 1);
    expect(find.text('Request failed'), findsOneWidget);
    expect(
      find.text('Unavailable — no IPv6 connection or request failed'),
      findsOneWidget,
    );
  });

  testWidgets('external IP button is disabled while lookup is pending', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    final Completer<ExternalIpLookupResult> pending =
        Completer<ExternalIpLookupResult>();
    final FakeExternalIpService externalIpService = FakeExternalIpService(
      pendingLookup: pending,
    );
    await _pumpApp(
      tester,
      connectivityService: connectivityService,
      externalIpService: externalIpService,
    );

    await _scrollToText(tester, 'Check external IP');
    await tester.tap(find.text('Check external IP'));
    await tester.pump();

    expect(find.text('Checking external IP…'), findsOneWidget);
    final FilledButton button = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('Checking external IP…'),
        matching: find.byWidgetPredicate(
          (Widget widget) => widget is FilledButton,
        ),
      ),
    );
    expect(button.onPressed, isNull);

    pending.complete(
      const ExternalIpLookupResult(
        ipv4Address: '203.0.113.10',
        ipv6Address: '2001:db8::10',
        ipv4Failed: false,
        ipv6Failed: false,
      ),
    );
    await tester.pumpAndSettle();
    await _scrollToText(tester, '203.0.113.10');

    expect(find.text('Check external IP'), findsOneWidget);
    expect(find.text('203.0.113.10'), findsOneWidget);
  });

  testWidgets('returning from the background reloads the snapshot', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    final Map<String, Object?> updatedMap = sampleSnapshotMap();
    final Map<String, Object?> updatedWifi =
        updatedMap['wifi']! as Map<String, Object?>;
    updatedWifi['networkName'] = 'Updated Wi-Fi';
    connectivityService.snapshot = ConnectivitySnapshot.fromMap(updatedMap);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    expect(connectivityService.loadCount, 1);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(connectivityService.loadCount, 2);
    await _scrollToText(tester, 'Updated Wi-Fi');
    expect(find.text('Updated Wi-Fi'), findsOneWidget);
  });

  testWidgets('an empty snapshot degrades to unavailable and empty states', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: ConnectivitySnapshot.fromMap(<String, dynamic>{}),
    );
    await _pumpApp(tester, connectivityService: connectivityService);

    expect(find.text('No active network'), findsWidgets);
    await _scrollToText(tester, 'No interfaces available');
    expect(find.text('No interfaces available'), findsOneWidget);
    await _scrollToText(tester, 'No SIM information available');
    expect(find.text('No SIM information available'), findsOneWidget);
    await _scrollToText(tester, 'External IP');
    expect(find.text('Not checked yet'), findsOneWidget);
  });

  testWidgets('app title is in the scroll view and scrolls away', (
    WidgetTester tester,
  ) async {
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
    );

    expect(
      find.descendant(of: find.byType(AppBar), matching: find.text('AndoConn')),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(ListView).first,
        matching: find.text('AndoConn'),
      ),
      findsOneWidget,
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, -1200));
    await tester.pumpAndSettle();
    expect(find.text('AndoConn'), findsNothing);
  });

  testWidgets('drawer chooses and saves the theme and shows the version', (
    WidgetTester tester,
  ) async {
    final FakeAppSettingsService settings = FakeAppSettingsService(
      themeMode: ThemeMode.dark,
      appVersion: '1.0.0',
    );
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
      appSettingsService: settings,
    );

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.dark,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
    expect(find.text('System default'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('Version 1.0.0'), findsOneWidget);

    await tester.tap(find.text('Light'));
    await tester.pumpAndSettle();

    expect(settings.savedThemeModes, <ThemeMode>[ThemeMode.light]);
    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode,
      ThemeMode.light,
    );
    expect(find.text('Appearance'), findsNothing);
  });

  testWidgets('technical values and row labels show glossary explanations', (
    WidgetTester tester,
  ) async {
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
    );

    await _scrollToText(tester, 'Signal strengths');
    final Finder lteLabel = find.text('LTE').last;
    await tester.ensureVisible(lteLabel);
    await tester.pumpAndSettle();
    await tester.tap(lteLabel);
    await tester.pumpAndSettle();
    expect(
      find.text('LTE (Long Term Evolution) is the 4G cellular standard.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(
      find.text('LTE (Long Term Evolution) is the 4G cellular standard.'),
      findsNothing,
    );

    await _scrollToText(tester, 'SIM type');
    await tester.tap(find.text('SIM type'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Whether Android reports this subscription'),
      findsOneWidget,
    );
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
  });

  testWidgets('drawer shows only languages that have translations', (
    WidgetTester tester,
  ) async {
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
      supportedLocales: <Locale>[Locale('en')],
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('עברית'), findsNothing);
    expect(find.text('العربية'), findsNothing);
    expect(find.textContaining('Right-to-left languages'), findsNothing);
  });

  testWidgets('language selection switches direction and is saved', (
    WidgetTester tester,
  ) async {
    final FakeAppSettingsService settings = FakeAppSettingsService();
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
      appSettingsService: settings,
      supportedLocales: <Locale>[Locale('en'), Locale('he')],
    );

    expect(
      Directionality.of(tester.element(find.text('Overview'))),
      TextDirection.ltr,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
    expect(find.text('עברית'), findsOneWidget);
    expect(find.text('العربية'), findsNothing);
    expect(find.textContaining('Right-to-left languages'), findsOneWidget);

    await tester.tap(find.text('עברית'));
    await tester.pumpAndSettle();

    expect(settings.savedLanguageCodes, <String>['he']);
    expect(
      Directionality.of(tester.element(find.byType(Scaffold).first)),
      TextDirection.rtl,
    );
    expect(find.text('סקירה'), findsOneWidget);
    expect(find.text('Language'), findsNothing);
  });

  testWidgets(
    'a saved available right-to-left language is applied on startup',
    (WidgetTester tester) async {
      final FakeAppSettingsService settings = FakeAppSettingsService(
        languageCode: 'he',
      );
      await _pumpApp(
        tester,
        connectivityService: FakeConnectivityService(
          snapshot: sampleSnapshot(),
        ),
        appSettingsService: settings,
        supportedLocales: <Locale>[Locale('en'), Locale('he')],
      );

      expect(
        Directionality.of(tester.element(find.byType(Scaffold).first)),
        TextDirection.rtl,
      );
      expect(find.text('סקירה'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();

      expect(settings.savedLanguageCodes, <String>['en']);
      expect(
        Directionality.of(tester.element(find.byType(Scaffold).first)),
        TextDirection.ltr,
      );
      expect(find.text('Overview'), findsOneWidget);
    },
  );

  testWidgets('a saved language without a translation falls back to English', (
    WidgetTester tester,
  ) async {
    final FakeAppSettingsService settings = FakeAppSettingsService(
      languageCode: 'he',
    );
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
      appSettingsService: settings,
      supportedLocales: <Locale>[Locale('en')],
    );

    expect(
      Directionality.of(tester.element(find.text('Overview'))),
      TextDirection.ltr,
    );

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    expect(find.text('English'), findsOneWidget);
    expect(find.text('עברית'), findsNothing);
  });

  testWidgets('down network interfaces are grouped and collapsed by default', (
    WidgetTester tester,
  ) async {
    final Map<String, Object?> map = sampleSnapshotMap();
    final List<Map<String, Object?>> interfaces =
        map['networkInterfaces']! as List<Map<String, Object?>>;
    interfaces.add(<String, Object?>{
      'name': 'eth0',
      'isUp': false,
      'maximumTransmissionUnit': 1500,
      'addresses': <String>[],
    });

    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(
        snapshot: ConnectivitySnapshot.fromMap(map),
      ),
    );

    await _scrollToText(tester, 'Down network interfaces (1)');
    expect(find.text('eth0'), findsNothing);

    await tester.tap(find.text('Down network interfaces (1)'));
    await tester.pumpAndSettle();
    expect(find.text('eth0'), findsOneWidget);
  });

  testWidgets('up network interfaces are counted and collapsed by default', (
    WidgetTester tester,
  ) async {
    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(snapshot: sampleSnapshot()),
    );

    await _scrollToText(tester, 'Network interfaces (1)');
    expect(find.text('192.168.1.23'), findsNothing);

    await tester.tap(find.text('Network interfaces (1)'));
    await tester.pumpAndSettle();
    expect(find.text('192.168.1.23'), findsOneWidget);
  });

  testWidgets('multi-entry nested groups are counted and collapsed', (
    WidgetTester tester,
  ) async {
    final Map<String, Object?> map = sampleSnapshotMap();
    final Map<String, Object?> bluetooth =
        map['bluetooth']! as Map<String, Object?>;
    (bluetooth['bondedDevices']! as List<Map<String, Object?>>).add(
      <String, Object?>{'name': 'Example Watch', 'type': 'LOW_ENERGY'},
    );
    (bluetooth['connectedDevices']! as List<Map<String, Object?>>).add(
      <String, Object?>{'profile': 'GATT', 'name': 'Example Watch'},
    );
    final Map<String, Object?> location =
        map['location']! as Map<String, Object?>;
    (location['locations']! as List<Map<String, Object?>>).add(
      <String, Object?>{
        'provider': 'network',
        'latitude': 40.0,
        'longitude': 20.0,
        'accuracyMeters': 30.0,
        'altitudeMeters': 5.0,
        'speedMetersPerSecond': 0.0,
        'bearingDegrees': 0.0,
        'timestampMillis': 1700000000001,
      },
    );

    await _pumpApp(
      tester,
      connectivityService: FakeConnectivityService(
        snapshot: ConnectivitySnapshot.fromMap(map),
      ),
    );

    await _scrollToText(tester, 'Bonded devices (2)');
    expect(find.text('Example Watch'), findsNothing);
    await tester.tap(find.text('Bonded devices (2)'));
    await tester.pumpAndSettle();
    expect(find.text('Example Watch'), findsOneWidget);

    await _scrollToText(tester, 'Connected devices (2)');
    expect(find.text('GATT'), findsNothing);
    await tester.tap(find.text('Connected devices (2)'));
    await tester.pumpAndSettle();
    expect(find.text('GATT'), findsOneWidget);

    await _scrollToText(tester, 'Last known locations (2)');
    expect(find.text('40.000000'), findsNothing);
    await tester.tap(find.text('Last known locations (2)'));
    await tester.pumpAndSettle();
    expect(find.text('40.000000'), findsOneWidget);
  });

  testWidgets('drawer refresh reloads connectivity data and closes', (
    WidgetTester tester,
  ) async {
    final FakeConnectivityService connectivityService = FakeConnectivityService(
      snapshot: sampleSnapshot(),
    );
    await _pumpApp(tester, connectivityService: connectivityService);
    expect(connectivityService.loadCount, 1);

    await tester.tap(find.byIcon(Icons.menu));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Refresh'));
    await tester.pumpAndSettle();

    expect(connectivityService.loadCount, 2);
    expect(find.text('Appearance'), findsNothing);
  });
}
