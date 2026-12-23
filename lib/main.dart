import 'package:material_ui/material_ui.dart';

import 'connectivity/connectivity_service.dart';
import 'connectivity/external_ip_service.dart';
import 'l10n/generated/app_localizations.dart';
import 'ui/connectivity_dashboard_page.dart';

void main() {
  runApp(const AndoConnApp());
}

/// Root widget: themes, localizations, and the dashboard page.
///
/// The services are constructor parameters with production defaults so widget
/// tests can inject fakes without touching Android channels or the network.
/// Light and dark Material 3 themes follow the system setting.
class AndoConnApp extends StatelessWidget {
  const AndoConnApp({
    super.key,
    this.connectivityService = const ConnectivityService(),
    this.externalIpService = const ExternalIpService(),
  });

  final ConnectivityService connectivityService;
  final ExternalIpService externalIpService;

  @override
  Widget build(BuildContext context) {
    const Color seedColor = Color(0xFF006A6A);
    final ColorScheme lightColorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
    );
    final ColorScheme darkColorScheme = ColorScheme.fromSeed(
      seedColor: seedColor,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: lightColorScheme, useMaterial3: true),
      darkTheme: ThemeData(colorScheme: darkColorScheme, useMaterial3: true),
      themeMode: ThemeMode.system,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ConnectivityDashboardPage(
        connectivityService: connectivityService,
        externalIpService: externalIpService,
      ),
    );
  }
}
