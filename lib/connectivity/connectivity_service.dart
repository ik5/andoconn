import 'package:flutter/services.dart';

import 'connectivity_models.dart';

/// Dart wrapper around the Android method channel in `MainActivity.kt`.
///
/// The channel name must match `CONNECTIVITY_CHANNEL` in `MainActivity.kt`.
/// Tests replace subclasses or mock the channel rather than starting Android.
class ConnectivityService {
  const ConnectivityService();

  static const MethodChannel _channel = MethodChannel(
    'com.linesip.andoconn/connectivity',
  );

  /// Reads one snapshot from Android and converts it into typed Dart models.
  ///
  /// Throws if the channel is unavailable or the reply is not a map. A
  /// malformed field inside a valid map is handled by the model parsers.
  Future<ConnectivitySnapshot> loadSnapshot() async {
    final Object? result = await _channel.invokeMethod<Object?>('getSnapshot');
    if (result is! Map) {
      throw const FormatException('Unexpected native snapshot format.');
    }
    final Map<String, dynamic> snapshotMap = result.map(
      (key, value) => MapEntry(key.toString(), value),
    );
    return ConnectivitySnapshot.fromMap(snapshotMap);
  }

  /// Asks Android to show the permission dialog for [permissionGroup].
  ///
  /// [permissionGroup] must be `location`, `phoneState`, or `bluetoothConnect`
  /// (see `permissionsForGroup` in `MainActivity.kt`). Returns whether every
  /// requested permission was granted.
  Future<bool> requestPermission(String permissionGroup) async {
    final bool? granted = await _channel.invokeMethod<bool>(
      'requestPermission',
      <String, Object>{'group': permissionGroup},
    );
    return granted ?? false;
  }

  /// Opens the Android system settings page for this app.
  Future<void> openAppSettings() async {
    await _channel.invokeMethod<void>('openAppSettings');
  }
}
