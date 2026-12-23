import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'connectivity/connectivity_service.dart';
import 'connectivity/external_ip_service.dart';
import 'l10n/generated/app_localizations.dart';
import 'settings/app_settings_service.dart';
import 'settings/language_options.dart';
import 'ui/connectivity_dashboard_page.dart';

void main() {
  runApp(const AndoConnApp());
}

/// Root widget: themes, localizations, and the dashboard page.
///
/// The services are constructor parameters with production defaults so widget
/// tests can inject fakes without touching Android channels or the network.
/// Theme mode and language start from their defaults and use the remembered
/// choices when loaded. The language choice sets the layout direction; text
/// stays English until translations are added.
class AndoConnApp extends StatefulWidget {
  const AndoConnApp({
    super.key,
    this.connectivityService = const ConnectivityService(),
    this.externalIpService = const ExternalIpService(),
    this.appSettingsService = const AppSettingsService(),
    this.supportedLocales = AppLocalizations.supportedLocales,
  });

  final ConnectivityService connectivityService;
  final ExternalIpService externalIpService;
  final AppSettingsService appSettingsService;

  /// Languages the app can display. Defaults to the generated localization
  /// list; tests override it to model a future translation being available.
  final List<Locale> supportedLocales;

  @override
  State<AndoConnApp> createState() => _AndoConnAppState();
}

class _AndoConnAppState extends State<AndoConnApp> {
  ThemeMode _themeMode = ThemeMode.system;
  String _languageCode = defaultLanguageCode;
  String? _appVersion;

  @override
  void initState() {
    super.initState();
    unawaited(_loadSettings());
  }

  Future<void> _loadSettings() async {
    ThemeMode themeMode = ThemeMode.system;
    String languageCode = defaultLanguageCode;
    String? appVersion;
    try {
      themeMode = await widget.appSettingsService.loadThemeMode();
    } catch (error) {
      debugPrint('Could not load theme mode: $error');
    }
    try {
      languageCode = await widget.appSettingsService.loadLanguageCode();
    } catch (error) {
      debugPrint('Could not load language code: $error');
    }
    // A remembered language can disappear if its translation is removed.
    final List<LanguageOption> availableLanguages = availableLanguageOptions(
      widget.supportedLocales,
    );
    if (!availableLanguages.any(
      (LanguageOption option) => option.code == languageCode,
    )) {
      languageCode = availableLanguages.first.code;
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
      _languageCode = languageCode;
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

  Future<void> _changeLanguageCode(String code) async {
    if (code == _languageCode) {
      return;
    }
    setState(() {
      _languageCode = code;
    });
    try {
      await widget.appSettingsService.saveLanguageCode(code);
    } catch (error) {
      debugPrint('Could not save language code: $error');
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
      locale: localeForLanguageCode(_languageCode),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: widget.supportedLocales,
      // The chosen locale provides the translated text; this explicit
      // Directionality also covers languages whose translation is missing.
      builder: (BuildContext context, Widget? child) {
        return Directionality(
          textDirection: textDirectionForLanguageCode(_languageCode),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: ConnectivityDashboardPage(
        connectivityService: widget.connectivityService,
        externalIpService: widget.externalIpService,
        themeMode: _themeMode,
        onThemeModeChanged: (ThemeMode mode) =>
            unawaited(_changeThemeMode(mode)),
        languageCode: _languageCode,
        onLanguageCodeChanged: (String code) =>
            unawaited(_changeLanguageCode(code)),
        availableLanguages: availableLanguageOptions(widget.supportedLocales),
        appVersion: _appVersion,
      ),
    );
  }
}
