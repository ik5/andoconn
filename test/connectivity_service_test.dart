import 'package:andoconn/connectivity/connectivity_models.dart';
import 'package:andoconn/connectivity/connectivity_service.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_snapshot.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel(
    'com.linesip.andoconn/connectivity',
  );
  const ConnectivityService service = ConnectivityService();

  void setHandler(Future<Object?> Function(MethodCall call) handler) {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, handler);
  }

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('loadSnapshot requests getSnapshot and parses the reply', () async {
    String? methodName;
    setHandler((MethodCall call) async {
      methodName = call.method;
      return sampleSnapshotMap();
    });

    final ConnectivitySnapshot snapshot = await service.loadSnapshot();

    expect(methodName, 'getSnapshot');
    expect(snapshot.wifi.networkName, 'Home Wi-Fi');
    expect(snapshot.cellular.sims.single.carrierName, 'Example Mobile');
    expect(snapshot.networkInterfaces.single.name, 'wlan0');
  });

  test('loadSnapshot converts non-string map keys to strings', () async {
    setHandler((MethodCall call) async {
      return <Object?, Object?>{
        1: <Object?, Object?>{'enabled': true},
      };
    });

    final ConnectivitySnapshot snapshot = await service.loadSnapshot();

    expect(snapshot.permissions.fineLocationGranted, isFalse);
    expect(snapshot.wifi.networkName, isNull);
  });

  test('loadSnapshot rejects a non-map native reply', () async {
    setHandler((MethodCall call) async => 'not a map');

    await expectLater(service.loadSnapshot(), throwsA(isA<FormatException>()));
  });

  test('loadSnapshot rejects an empty native reply', () async {
    setHandler((MethodCall call) async => null);

    await expectLater(service.loadSnapshot(), throwsA(isA<FormatException>()));
  });

  test(
    'requestPermission sends the group name and returns the result',
    () async {
      Object? receivedArguments;
      setHandler((MethodCall call) async {
        receivedArguments = call.arguments;
        return true;
      });

      final bool granted = await service.requestPermission('location');

      expect(granted, isTrue);
      expect(receivedArguments, <String, Object>{'group': 'location'});
    },
  );

  test('requestPermission returns false for null or false results', () async {
    setHandler((MethodCall call) async => false);
    expect(await service.requestPermission('phoneState'), isFalse);

    setHandler((MethodCall call) async => null);
    expect(await service.requestPermission('bluetoothConnect'), isFalse);
  });

  test('openAppSettings invokes the matching channel method', () async {
    String? methodName;
    setHandler((MethodCall call) async {
      methodName = call.method;
      return null;
    });

    await service.openAppSettings();

    expect(methodName, 'openAppSettings');
  });
}
