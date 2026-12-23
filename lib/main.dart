import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'connectivity/connectivity_service.dart';
import 'connectivity/external_ip_service.dart';
import 'l10n/generated/app_localizations.dart';
import 'settings/app_settings_service.dart';
import 'ui/connectivity_dashboard_page.dart';

void main() {
  runApp(const AndoConnApp());
}

/// Root widget: themes, localizations, and the dashboard page.
///
/// The services are constructor parameters with production defaults so widget
/// tests can inject fakes without touching Android channels or the network.
/// The theme mode starts as system and uses the remembered choice when loaded.
class AndoConnApp extends StatefulWidget {
  const AndoConnApp({
    super.key,
    this.connectivityService = const ConnectivityService(),
    this.externalIpService = const ExternalIpService(),
    this.appSettingsService = const AppSettingsService(),
  });

  final ConnectivityService connectivityService;
  final ExternalIpService externalIpService;
  final AppSettingsService appSettingsService;

  @override
  State<AndoConnApp> createState() => _AndoConnAppState();
}

class _AndoConnAppState extends State<AndoConnApp> {
  ThemeMode _themeMode = ThemeMode.system;
  String? _appVersion;

  @override
  void initState() {
    super.initState();
    unawaited(_loadSettings());
  }

  Future<void> _loadSettings() async {
    ThemeMode themeMode = ThemeMode.system;
    String? appVersion;
    try {
      themeMode = await widget.appSettingsService.loadThemeMode();
    } catch (error) {
      debugPrint('Could not load theme mode: $error');
    }
    try {
      appVersion = await widget.appSettingsService.loadAppVersion();
    } catch (error) {
      debugPrint('Could not load app version: $error');
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _themeMode = themeMode;
      _appVersion = appVersion;
    });
  }

  Future<void> _changeThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) {
      return;
    }
    setState(() {
      _themeMode = mode;
    });
    try {
      await widget.appSettingsService.saveThemeMode(mode);
    } catch (error) {
      debugPrint('Could not save theme mode: $error');
    }
  }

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
      themeMode: _themeMode,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ConnectivityDashboardPage(
        connectivityService: widget.connectivityService,
        externalIpService: widget.externalIpService,
        themeMode: _themeMode,
        onThemeModeChanged: (ThemeMode mode) =>
            unawaited(_changeThemeMode(mode)),
        appVersion: _appVersion,
      ),
    );
  }
}
