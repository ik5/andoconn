import 'dart:async';

import 'package:andoconn/connectivity/connectivity_models.dart';
import 'package:andoconn/connectivity/connectivity_service.dart';
import 'package:andoconn/connectivity/external_ip_service.dart';
import 'package:andoconn/settings/app_settings_service.dart';
import 'package:material_ui/material_ui.dart';

/// Controllable stand-in for the Android method channel wrapper.
class FakeConnectivityService extends ConnectivityService {
  FakeConnectivityService({required this.snapshot, this.loadError});

  ConnectivitySnapshot? snapshot;
  Object? loadError;
  Object? permissionRequestError;
  int loadCount = 0;
  int openSettingsCount = 0;
  final List<String> requestedPermissionGroups = <String>[];

  @override
  Future<ConnectivitySnapshot> loadSnapshot() async {
    loadCount += 1;
    final Object? error = loadError;
    if (error != null) {
      throw error;
    }
    return snapshot!;
  }

  @override
  Future<bool> requestPermission(String permissionGroup) async {
    requestedPermissionGroups.add(permissionGroup);
    final Object? error = permissionRequestError;
    if (error != null) {
      throw error;
    }
    return true;
  }

  @override
  Future<void> openAppSettings() async {
    openSettingsCount += 1;
  }
}

/// Controllable stand-in for the native app settings channel.
class FakeAppSettingsService extends AppSettingsService {
  FakeAppSettingsService({
    this.themeMode = ThemeMode.system,
    this.languageCode = 'en',
    this.appVersion = '1.0.0',
    this.loadError,
  });

  ThemeMode themeMode;
  String languageCode;
  String? appVersion;
  Object? loadError;
  final List<ThemeMode> savedThemeModes = <ThemeMode>[];
  final List<String> savedLanguageCodes = <String>[];

  @override
  Future<ThemeMode> loadThemeMode() async {
    final Object? error = loadError;
    if (error != null) {
      throw error;
    }
    return themeMode;
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    savedThemeModes.add(mode);
    themeMode = mode;
  }

  @override
  Future<String> loadLanguageCode() async {
    final Object? error = loadError;
    if (error != null) {
      throw error;
    }
    return languageCode;
  }

  @override
  Future<void> saveLanguageCode(String code) async {
    savedLanguageCodes.add(code);
    languageCode = code;
  }

  @override
  Future<String?> loadAppVersion() async {
    return appVersion;
  }
}

/// Controllable stand-in for the ipify.org lookup.
class FakeExternalIpService extends ExternalIpService {
  FakeExternalIpService({
    this.result = const ExternalIpLookupResult(
      ipv4Address: '203.0.113.10',
      ipv6Address: '2001:db8::10',
      ipv4Failed: false,
      ipv6Failed: false,
    ),
    this.lookupError,
    this.pendingLookup,
  });

  ExternalIpLookupResult result;
  Object? lookupError;
  Completer<ExternalIpLookupResult>? pendingLookup;
  int lookupCount = 0;

  @override
  Future<ExternalIpLookupResult> lookup() async {
    lookupCount += 1;
    final Completer<ExternalIpLookupResult>? completer = pendingLookup;
    if (completer != null) {
      return completer.future;
    }
    final Object? error = lookupError;
    if (error != null) {
      throw error;
    }
    return result;
  }
}
