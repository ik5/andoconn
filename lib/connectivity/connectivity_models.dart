/// Plain Dart data models for the snapshot returned by the Android layer.
///
/// The Kotlin code in `android/app/src/main/kotlin` sends one map through the
/// platform channel. [`ConnectivitySnapshot.fromMap`] turns that loosely typed
/// map into these typed objects so widgets never have to cast raw channel data.
/// Every `fromMap` factory treats missing, `null`, or wrongly typed values as
/// "not available" instead of throwing, because Android may withhold any field
/// depending on permissions, OS version, device vendor, or system policy.
library;

Map<String, dynamic> _stringKeyedMap(Object? value) {
  if (value is Map) {
    return value.map((key, mapValue) => MapEntry(key.toString(), mapValue));
  }
  return const <String, dynamic>{};
}

List<Object?> _objectList(Object? value) {
  return value is List ? value : const <Object?>[];
}

List<String> _stringList(Object? value) {
  return _objectList(value).whereType<String>().toList(growable: false);
}

String? _stringOrNull(Object? value) {
  return value is String ? value : null;
}

bool? _boolOrNull(Object? value) {
  return value is bool ? value : null;
}

int? _intOrNull(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  return null;
}

double? _doubleOrNull(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  return null;
}

/// The complete dashboard snapshot for one refresh.
///
/// Constructed from the map returned by the `getSnapshot` method channel call.
class ConnectivitySnapshot {
  const ConnectivitySnapshot({
    required this.permissions,
    required this.overview,
    required this.networkInterfaces,
    required this.wifi,
    required this.cellular,
    required this.bluetooth,
    required this.location,
  });

  final PermissionSnapshot permissions;
  final OverviewSnapshot overview;
  final List<NetworkInterfaceSnapshot> networkInterfaces;
  final WifiSnapshot wifi;
  final CellularSnapshot cellular;
  final BluetoothSnapshot bluetooth;
  final LocationSnapshot location;

  /// Parses the top-level map sent by `ConnectivitySnapshotReader` in Kotlin.
  factory ConnectivitySnapshot.fromMap(Map<String, dynamic> map) {
    return ConnectivitySnapshot(
      permissions: PermissionSnapshot.fromMap(
        _stringKeyedMap(map['permissions']),
      ),
      overview: OverviewSnapshot.fromMap(_stringKeyedMap(map['overview'])),
      networkInterfaces: _objectList(map['networkInterfaces'])
          .map(
            (item) => NetworkInterfaceSnapshot.fromMap(_stringKeyedMap(item)),
          )
          .toList(growable: false),
      wifi: WifiSnapshot.fromMap(_stringKeyedMap(map['wifi'])),
      cellular: CellularSnapshot.fromMap(_stringKeyedMap(map['cellular'])),
      bluetooth: BluetoothSnapshot.fromMap(_stringKeyedMap(map['bluetooth'])),
      location: LocationSnapshot.fromMap(_stringKeyedMap(map['location'])),
    );
  }
}

/// Which runtime permissions Android currently reports as granted.
///
/// UI sections use these flags to decide whether to show a permission notice.
/// The actual network/location/bluetooth data still comes from the other
/// snapshots; Android may omit fields even when a permission is granted.
class PermissionSnapshot {
  const PermissionSnapshot({
    required this.fineLocationGranted,
    required this.coarseLocationGranted,
    required this.phoneStateGranted,
    required this.bluetoothConnectRequired,
    required this.bluetoothConnectGranted,
  });

  final bool fineLocationGranted;
  final bool coarseLocationGranted;
  final bool phoneStateGranted;
  final bool bluetoothConnectRequired;
  final bool bluetoothConnectGranted;

  /// True when either approximate or precise location is granted.
  bool get hasAnyLocationPermission {
    return fineLocationGranted || coarseLocationGranted;
  }

  /// Wi-Fi SSID/network details are reliable only with precise location.
  bool get hasWirelessNetworkPermission {
    return fineLocationGranted;
  }

  /// Bluetooth device lists need `BLUETOOTH_CONNECT` only on Android 12+.
  bool get hasBluetoothPermission {
    return !bluetoothConnectRequired || bluetoothConnectGranted;
  }

  factory PermissionSnapshot.fromMap(Map<String, dynamic> map) {
    return PermissionSnapshot(
      fineLocationGranted: _boolOrNull(map['fineLocationGranted']) ?? false,
      coarseLocationGranted: _boolOrNull(map['coarseLocationGranted']) ?? false,
      phoneStateGranted: _boolOrNull(map['phoneStateGranted']) ?? false,
      bluetoothConnectRequired:
          _boolOrNull(map['bluetoothConnectRequired']) ?? false,
      bluetoothConnectGranted:
          _boolOrNull(map['bluetoothConnectGranted']) ?? false,
    );
  }
}

/// Which major Android features this device reports.
///
/// A missing feature explains why a section stays unavailable (for example no
/// telephony hardware means no SIM rows). `esim` is `null` below Android 9.
class DeviceFeatureSnapshot {
  const DeviceFeatureSnapshot({
    required this.wifi,
    required this.telephony,
    required this.bluetooth,
    required this.gps,
    required this.esim,
  });

  final bool? wifi;
  final bool? telephony;
  final bool? bluetooth;
  final bool? gps;
  final bool? esim;

  factory DeviceFeatureSnapshot.fromMap(Map<String, dynamic> map) {
    return DeviceFeatureSnapshot(
      wifi: _boolOrNull(map['wifi']),
      telephony: _boolOrNull(map['telephony']),
      bluetooth: _boolOrNull(map['bluetooth']),
      gps: _boolOrNull(map['gps']),
      esim: _boolOrNull(map['esim']),
    );
  }
}

/// Device-wide overview flags and the active network list.
class OverviewSnapshot {
  const OverviewSnapshot({
    required this.airplaneMode,
    required this.dataSaverEnabled,
    required this.defaultNetwork,
    required this.networks,
    required this.defaultDataSubscriptionId,
    required this.androidVersion,
    required this.apiLevel,
    required this.securityPatchLevel,
    required this.deviceFeatures,
  });

  final bool? airplaneMode;
  final bool? dataSaverEnabled;
  final NetworkSnapshot? defaultNetwork;
  final List<NetworkSnapshot> networks;
  final int? defaultDataSubscriptionId;
  final String? androidVersion;
  final int? apiLevel;
  final String? securityPatchLevel;
  final DeviceFeatureSnapshot deviceFeatures;

  factory OverviewSnapshot.fromMap(Map<String, dynamic> map) {
    final Object? defaultNetworkValue = map['defaultNetwork'];
    return OverviewSnapshot(
      airplaneMode: _boolOrNull(map['airplaneMode']),
      dataSaverEnabled: _boolOrNull(map['dataSaverEnabled']),
      defaultNetwork: defaultNetworkValue is Map
          ? NetworkSnapshot.fromMap(_stringKeyedMap(defaultNetworkValue))
          : null,
      networks: _objectList(map['networks'])
          .map((item) => NetworkSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
      defaultDataSubscriptionId: _intOrNull(map['defaultDataSubscriptionId']),
      androidVersion: _stringOrNull(map['androidVersion']),
      apiLevel: _intOrNull(map['apiLevel']),
      securityPatchLevel: _stringOrNull(map['securityPatchLevel']),
      deviceFeatures: DeviceFeatureSnapshot.fromMap(
        _stringKeyedMap(map['deviceFeatures']),
      ),
    );
  }
}

/// One route entry from Android's `LinkProperties.routes`.
class NetworkRouteSnapshot {
  const NetworkRouteSnapshot({
    required this.destination,
    required this.gateway,
    required this.interfaceName,
  });

  final String? destination;
  final String? gateway;
  final String? interfaceName;

  factory NetworkRouteSnapshot.fromMap(Map<String, dynamic> map) {
    return NetworkRouteSnapshot(
      destination: _stringOrNull(map['destination']),
      gateway: _stringOrNull(map['gateway']),
      interfaceName: _stringOrNull(map['interfaceName']),
    );
  }
}

/// Connectivity capabilities, addresses, DNS, and proxy data for one network.
class NetworkSnapshot {
  const NetworkSnapshot({
    required this.isDefault,
    required this.interfaceName,
    required this.transports,
    required this.internet,
    required this.validated,
    required this.captivePortal,
    required this.metered,
    required this.linkAddresses,
    required this.routes,
    required this.dnsServers,
    required this.searchDomains,
    required this.privateDnsActive,
    required this.privateDnsHostname,
    required this.httpProxy,
    required this.downstreamBandwidthKbps,
    required this.upstreamBandwidthKbps,
  });

  final bool isDefault;
  final String? interfaceName;
  final List<String> transports;
  final bool? internet;
  final bool? validated;
  final bool? captivePortal;
  final bool? metered;
  final List<String> linkAddresses;
  final List<NetworkRouteSnapshot> routes;
  final List<String> dnsServers;
  final List<String> searchDomains;
  final bool? privateDnsActive;
  final String? privateDnsHostname;
  final String? httpProxy;
  final int? downstreamBandwidthKbps;
  final int? upstreamBandwidthKbps;

  factory NetworkSnapshot.fromMap(Map<String, dynamic> map) {
    return NetworkSnapshot(
      isDefault: _boolOrNull(map['isDefault']) ?? false,
      interfaceName: _stringOrNull(map['interfaceName']),
      transports: _stringList(map['transports']),
      internet: _boolOrNull(map['internet']),
      validated: _boolOrNull(map['validated']),
      captivePortal: _boolOrNull(map['captivePortal']),
      metered: _boolOrNull(map['metered']),
      linkAddresses: _stringList(map['linkAddresses']),
      routes: _objectList(map['routes'])
          .map((item) => NetworkRouteSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
      dnsServers: _stringList(map['dnsServers']),
      searchDomains: _stringList(map['searchDomains']),
      privateDnsActive: _boolOrNull(map['privateDnsActive']),
      privateDnsHostname: _stringOrNull(map['privateDnsHostname']),
      httpProxy: _stringOrNull(map['httpProxy']),
      downstreamBandwidthKbps: _intOrNull(map['downstreamBandwidthKbps']),
      upstreamBandwidthKbps: _intOrNull(map['upstreamBandwidthKbps']),
    );
  }
}

/// One operating-system network interface (for example `wlan0` or `tun0`).
class NetworkInterfaceSnapshot {
  const NetworkInterfaceSnapshot({
    required this.name,
    required this.isUp,
    required this.maximumTransmissionUnit,
    required this.addresses,
  });

  final String name;
  final bool? isUp;
  final int? maximumTransmissionUnit;
  final List<String> addresses;

  factory NetworkInterfaceSnapshot.fromMap(Map<String, dynamic> map) {
    return NetworkInterfaceSnapshot(
      name: _stringOrNull(map['name']) ?? '',
      isUp: _boolOrNull(map['isUp']),
      maximumTransmissionUnit: _intOrNull(map['maximumTransmissionUnit']),
      addresses: _stringList(map['addresses']),
    );
  }
}

/// Details of the current Wi-Fi connection, where Android exposes them.
class WifiSnapshot {
  const WifiSnapshot({
    required this.enabled,
    required this.networkName,
    required this.signalStrengthDbm,
    required this.linkSpeedMbps,
    required this.receiveLinkSpeedMbps,
    required this.transmitLinkSpeedMbps,
    required this.frequencyMhz,
    required this.channel,
    required this.band,
    required this.standard,
    required this.securityType,
  });

  final bool? enabled;
  final String? networkName;
  final int? signalStrengthDbm;
  final int? linkSpeedMbps;
  final int? receiveLinkSpeedMbps;
  final int? transmitLinkSpeedMbps;
  final int? frequencyMhz;
  final int? channel;
  final String? band;
  final String? standard;
  final String? securityType;

  factory WifiSnapshot.fromMap(Map<String, dynamic> map) {
    return WifiSnapshot(
      enabled: _boolOrNull(map['enabled']),
      networkName: _stringOrNull(map['networkName']),
      signalStrengthDbm: _intOrNull(map['signalStrengthDbm']),
      linkSpeedMbps: _intOrNull(map['linkSpeedMbps']),
      receiveLinkSpeedMbps: _intOrNull(map['receiveLinkSpeedMbps']),
      transmitLinkSpeedMbps: _intOrNull(map['transmitLinkSpeedMbps']),
      frequencyMhz: _intOrNull(map['frequencyMhz']),
      channel: _intOrNull(map['channel']),
      band: _stringOrNull(map['band']),
      standard: _stringOrNull(map['standard']),
      securityType: _stringOrNull(map['securityType']),
    );
  }
}

/// One SIM/subscription entry from Android's telephony APIs.
///
/// One radio technology's signal reading inside a SIM subscription.
class CellSignalSnapshot {
  const CellSignalSnapshot({
    required this.networkType,
    required this.dbm,
    required this.level,
  });

  final String? networkType;
  final int? dbm;
  final int? level;

  factory CellSignalSnapshot.fromMap(Map<String, dynamic> map) {
    return CellSignalSnapshot(
      networkType: _stringOrNull(map['networkType']),
      dbm: _intOrNull(map['dbm']),
      level: _intOrNull(map['level']),
    );
  }
}

/// Values are identifiers such as MCC/MNC and state tokens, not hardware IDs
/// like IMEI or ICCID.
class SimSnapshot {
  const SimSnapshot({
    required this.subscriptionId,
    required this.slotIndex,
    required this.isEmbedded,
    required this.carrierName,
    required this.displayName,
    required this.mobileCountryCode,
    required this.mobileNetworkCode,
    required this.countryIso,
    required this.roaming,
    required this.isDefaultDataSubscription,
    required this.simState,
    required this.dataNetworkType,
    required this.voiceNetworkType,
    required this.dataState,
    required this.signalStrengthLevel,
    required this.signalStrengthDbm,
    required this.signalStrengths,
  });

  final int? subscriptionId;
  final int? slotIndex;
  final bool? isEmbedded;
  final String? carrierName;
  final String? displayName;
  final String? mobileCountryCode;
  final String? mobileNetworkCode;
  final String? countryIso;
  final bool? roaming;
  final bool isDefaultDataSubscription;
  final String? simState;
  final String? dataNetworkType;
  final String? voiceNetworkType;
  final String? dataState;
  final int? signalStrengthLevel;
  final int? signalStrengthDbm;
  final List<CellSignalSnapshot> signalStrengths;

  factory SimSnapshot.fromMap(Map<String, dynamic> map) {
    return SimSnapshot(
      subscriptionId: _intOrNull(map['subscriptionId']),
      slotIndex: _intOrNull(map['slotIndex']),
      isEmbedded: _boolOrNull(map['isEmbedded']),
      carrierName: _stringOrNull(map['carrierName']),
      displayName: _stringOrNull(map['displayName']),
      mobileCountryCode: _stringOrNull(map['mobileCountryCode']),
      mobileNetworkCode: _stringOrNull(map['mobileNetworkCode']),
      countryIso: _stringOrNull(map['countryIso']),
      roaming: _boolOrNull(map['roaming']),
      isDefaultDataSubscription:
          _boolOrNull(map['isDefaultDataSubscription']) ?? false,
      simState: _stringOrNull(map['simState']),
      dataNetworkType: _stringOrNull(map['dataNetworkType']),
      voiceNetworkType: _stringOrNull(map['voiceNetworkType']),
      dataState: _stringOrNull(map['dataState']),
      signalStrengthLevel: _intOrNull(map['signalStrengthLevel']),
      signalStrengthDbm: _intOrNull(map['signalStrengthDbm']),
      signalStrengths: _objectList(map['signalStrengths'])
          .map((item) => CellSignalSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
    );
  }
}

/// Cellular data state and the list of active SIM subscriptions.
class CellularSnapshot {
  const CellularSnapshot({
    required this.defaultDataSubscriptionId,
    required this.dataEnabled,
    required this.sims,
  });

  final int? defaultDataSubscriptionId;
  final bool? dataEnabled;
  final List<SimSnapshot> sims;

  factory CellularSnapshot.fromMap(Map<String, dynamic> map) {
    return CellularSnapshot(
      defaultDataSubscriptionId: _intOrNull(map['defaultDataSubscriptionId']),
      dataEnabled: _boolOrNull(map['dataEnabled']),
      sims: _objectList(map['sims'])
          .map((item) => SimSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
    );
  }
}

/// A Bluetooth device paired with the phone (no hardware address is read).
class BluetoothDeviceSnapshot {
  const BluetoothDeviceSnapshot({required this.name, required this.type});

  final String? name;
  final String? type;

  factory BluetoothDeviceSnapshot.fromMap(Map<String, dynamic> map) {
    return BluetoothDeviceSnapshot(
      name: _stringOrNull(map['name']),
      type: _stringOrNull(map['type']),
    );
  }
}

/// A device currently connected through a Bluetooth profile (for example A2DP).
class ConnectedBluetoothDeviceSnapshot {
  const ConnectedBluetoothDeviceSnapshot({
    required this.profile,
    required this.name,
  });

  final String? profile;
  final String? name;

  factory ConnectedBluetoothDeviceSnapshot.fromMap(Map<String, dynamic> map) {
    return ConnectedBluetoothDeviceSnapshot(
      profile: _stringOrNull(map['profile']),
      name: _stringOrNull(map['name']),
    );
  }
}

/// Bluetooth adapter state plus paired and connected devices.
class BluetoothSnapshot {
  const BluetoothSnapshot({
    required this.supported,
    required this.enabled,
    required this.bondedDevices,
    required this.connectedDevices,
  });

  final bool supported;
  final bool? enabled;
  final List<BluetoothDeviceSnapshot> bondedDevices;
  final List<ConnectedBluetoothDeviceSnapshot> connectedDevices;

  factory BluetoothSnapshot.fromMap(Map<String, dynamic> map) {
    return BluetoothSnapshot(
      supported: _boolOrNull(map['supported']) ?? false,
      enabled: _boolOrNull(map['enabled']),
      bondedDevices: _objectList(map['bondedDevices'])
          .map((item) => BluetoothDeviceSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
      connectedDevices: _objectList(map['connectedDevices'])
          .map(
            (item) =>
                ConnectedBluetoothDeviceSnapshot.fromMap(_stringKeyedMap(item)),
          )
          .toList(growable: false),
    );
  }
}

/// One last-known location fix and its metadata.
class LocationFixSnapshot {
  const LocationFixSnapshot({
    required this.provider,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    required this.altitudeMeters,
    required this.speedMetersPerSecond,
    required this.bearingDegrees,
    required this.timestampMillis,
    required this.mocked,
  });

  final String? provider;
  final double? latitude;
  final double? longitude;
  final double? accuracyMeters;
  final double? altitudeMeters;
  final double? speedMetersPerSecond;
  final double? bearingDegrees;
  final int? timestampMillis;
  final bool? mocked;

  factory LocationFixSnapshot.fromMap(Map<String, dynamic> map) {
    return LocationFixSnapshot(
      provider: _stringOrNull(map['provider']),
      latitude: _doubleOrNull(map['latitude']),
      longitude: _doubleOrNull(map['longitude']),
      accuracyMeters: _doubleOrNull(map['accuracyMeters']),
      altitudeMeters: _doubleOrNull(map['altitudeMeters']),
      speedMetersPerSecond: _doubleOrNull(map['speedMetersPerSecond']),
      bearingDegrees: _doubleOrNull(map['bearingDegrees']),
      timestampMillis: _intOrNull(map['timestampMillis']),
      mocked: _boolOrNull(map['mocked']),
    );
  }
}

/// Live GNSS satellite totals and per-constellation counts.
class GnssSnapshot {
  const GnssSnapshot({
    required this.satelliteCount,
    required this.usedInFixCount,
    required this.constellationCounts,
    required this.averageCn0DbHz,
    required this.constellationAverageCn0DbHz,
  });

  final int? satelliteCount;
  final int? usedInFixCount;
  final Map<String, int> constellationCounts;
  final double? averageCn0DbHz;
  final Map<String, double> constellationAverageCn0DbHz;

  factory GnssSnapshot.fromMap(Map<String, dynamic> map) {
    final Map<String, int> constellationCounts = <String, int>{};
    _stringKeyedMap(map['constellationCounts']).forEach((key, value) {
      final int? count = _intOrNull(value);
      if (count != null) {
        constellationCounts[key] = count;
      }
    });
    final Map<String, double> constellationAverageCn0 = <String, double>{};
    _stringKeyedMap(map['constellationAverageCn0DbHz']).forEach((key, value) {
      final double? average = _doubleOrNull(value);
      if (average != null) {
        constellationAverageCn0[key] = average;
      }
    });
    return GnssSnapshot(
      satelliteCount: _intOrNull(map['satelliteCount']),
      usedInFixCount: _intOrNull(map['usedInFixCount']),
      constellationCounts: Map.unmodifiable(constellationCounts),
      averageCn0DbHz: _doubleOrNull(map['averageCn0DbHz']),
      constellationAverageCn0DbHz: Map.unmodifiable(constellationAverageCn0),
    );
  }
}

/// Location service/provider state, last known fixes, and GNSS counts.
class LocationSnapshot {
  const LocationSnapshot({
    required this.locationEnabled,
    required this.gpsProviderEnabled,
    required this.networkProviderEnabled,
    required this.passiveProviderEnabled,
    required this.providers,
    required this.locations,
    required this.gnss,
  });

  final bool? locationEnabled;
  final bool? gpsProviderEnabled;
  final bool? networkProviderEnabled;
  final bool? passiveProviderEnabled;
  final List<String> providers;
  final List<LocationFixSnapshot> locations;
  final GnssSnapshot? gnss;

  factory LocationSnapshot.fromMap(Map<String, dynamic> map) {
    final Object? gnssValue = map['gnss'];
    return LocationSnapshot(
      locationEnabled: _boolOrNull(map['locationEnabled']),
      gpsProviderEnabled: _boolOrNull(map['gpsProviderEnabled']),
      networkProviderEnabled: _boolOrNull(map['networkProviderEnabled']),
      passiveProviderEnabled: _boolOrNull(map['passiveProviderEnabled']),
      providers: _stringList(map['providers']),
      locations: _objectList(map['locations'])
          .map((item) => LocationFixSnapshot.fromMap(_stringKeyedMap(item)))
          .toList(growable: false),
      gnss: gnssValue is Map
          ? GnssSnapshot.fromMap(_stringKeyedMap(gnssValue))
          : null,
    );
  }
}
