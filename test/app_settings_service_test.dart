import 'package:andoconn/settings/app_settings_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel(
    'com.linesip.andoconn/connectivity',
  );
  const AppSettingsService service = AppSettingsService();

  void setHandler(Future<Object?> Function(MethodCall call) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, handler);
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('loadThemeMode maps every token and defaults unknown values', () async {
    final Map<Object?, ThemeMode> expected = <Object?, ThemeMode>{
      'system': ThemeMode.system,
      'light': ThemeMode.light,
      'dark': ThemeMode.dark,
      'future': ThemeMode.system,
      null: ThemeMode.system,
    };
    for (final MapEntry<Object?, ThemeMode> entry in expected.entries) {
      setHandler((MethodCall call) async {
        expect(call.method, 'getThemeMode');
        return entry.key;
      });
      expect(await service.loadThemeMode(), entry.value);
    }
  });

  test('saveThemeMode sends the stable token', () async {
    final List<MethodCall> calls = <MethodCall>[];
    setHandler((MethodCall call) async {
      calls.add(call);
      return null;
    });

    await service.saveThemeMode(ThemeMode.system);
    await service.saveThemeMode(ThemeMode.light);
    await service.saveThemeMode(ThemeMode.dark);

    expect(calls.map((MethodCall call) => call.method), <String>[
      'setThemeMode',
      'setThemeMode',
      'setThemeMode',
    ]);
    expect(
      calls
          .map(
            (MethodCall call) =>
                (call.arguments as Map<Object?, Object?>)['mode'],
          )
          .toList(growable: false),
      <String>['system', 'light', 'dark'],
    );
  });

  test('loadAppVersion requests the native package version', () async {
    String? methodName;
    setHandler((MethodCall call) async {
      methodName = call.method;
      return '1.0.0';
    });

    expect(await service.loadAppVersion(), '1.0.0');
    expect(methodName, 'getAppVersion');
  });

  test('loadLanguageCode keeps known codes and defaults others', () async {
    final Map<Object?, String> expected = <Object?, String>{
      'en': 'en',
      'he': 'he',
      'ar': 'ar',
      'future': 'en',
      null: 'en',
    };
    for (final MapEntry<Object?, String> entry in expected.entries) {
      setHandler((MethodCall call) async {
        expect(call.method, 'getLanguageCode');
        return entry.key;
      });
      expect(await service.loadLanguageCode(), entry.value);
    }
  });

  test('saveLanguageCode sends the code', () async {
    MethodCall? receivedCall;
    setHandler((MethodCall call) async {
      receivedCall = call;
      return null;
    });

    await service.saveLanguageCode('he');

    expect(receivedCall?.method, 'setLanguageCode');
    expect(receivedCall?.arguments, <String, Object>{'code': 'he'});
  });
}
