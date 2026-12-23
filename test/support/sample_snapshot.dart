import 'package:andoconn/connectivity/connectivity_models.dart';

/// Returns a mutable map shaped like the reply from Android's `getSnapshot`.
///
/// Tests can change a nested value and pass the result to
/// [ConnectivitySnapshot.fromMap] to model an Android version or permission
/// state that withholds that field.
Map<String, Object?> sampleSnapshotMap({
  bool fineLocationGranted = true,
  bool coarseLocationGranted = true,
  bool phoneStateGranted = true,
  bool bluetoothConnectGranted = true,
  bool bluetoothConnectRequired = true,
}) {
  final Map<String, Object?> defaultNetworkMap = <String, Object?>{
    'isDefault': true,
    'interfaceName': 'wlan0',
    'transports': <String>['WIFI'],
    'internet': true,
    'validated': true,
    'captivePortal': false,
    'metered': false,
    'linkAddresses': <String>['192.168.1.23/24'],
    'routes': <Map<String, Object?>>[
      <String, Object?>{
        'destination': '0.0.0.0/0',
        'gateway': '192.168.1.1',
        'interfaceName': 'wlan0',
      },
    ],
    'dnsServers': <String>['192.168.1.1'],
    'searchDomains': <String>['lan'],
    'privateDnsActive': false,
    'privateDnsHostname': null,
    'httpProxy': null,
    'downstreamBandwidthKbps': 866000,
    'upstreamBandwidthKbps': 433000,
  };

  return <String, Object?>{
    'permissions': <String, Object?>{
      'fineLocationGranted': fineLocationGranted,
      'coarseLocationGranted': coarseLocationGranted,
      'phoneStateGranted': phoneStateGranted,
      'bluetoothConnectRequired': bluetoothConnectRequired,
      'bluetoothConnectGranted': bluetoothConnectGranted,
    },
    'overview': <String, Object?>{
      'airplaneMode': false,
      'dataSaverEnabled': false,
      'defaultNetwork': defaultNetworkMap,
      'networks': <Map<String, Object?>>[defaultNetworkMap],
      'defaultDataSubscriptionId': 1,
      'androidVersion': '15',
      'apiLevel': 35,
      'securityPatchLevel': '2025-01-05',
      'deviceFeatures': <String, Object?>{
        'wifi': true,
        'telephony': true,
        'bluetooth': true,
        'gps': true,
        'esim': true,
      },
    },
    'networkInterfaces': <Map<String, Object?>>[
      <String, Object?>{
        'name': 'wlan0',
        'isUp': true,
        'maximumTransmissionUnit': 1500,
        'addresses': <String>['192.168.1.23'],
      },
    ],
    'wifi': <String, Object?>{
      'enabled': true,
      'networkName': 'Home Wi-Fi',
      'signalStrengthDbm': -55,
      'linkSpeedMbps': 433,
      'receiveLinkSpeedMbps': 433,
      'transmitLinkSpeedMbps': 433,
      'frequencyMhz': 5180,
      'channel': 36,
      'band': 'BAND_5_GHZ',
      'standard': '11AC',
      'securityType': 'SAE',
    },
    'cellular': <String, Object?>{
      'defaultDataSubscriptionId': 1,
      'dataEnabled': true,
      'sims': <Map<String, Object?>>[
        <String, Object?>{
          'subscriptionId': 1,
          'slotIndex': 0,
          'isEmbedded': false,
          'carrierName': 'Example Mobile',
          'displayName': 'Example Mobile',
          'mobileCountryCode': '310',
          'mobileNetworkCode': '260',
          'countryIso': 'us',
          'roaming': false,
          'isDefaultDataSubscription': true,
          'simState': 'READY',
          'dataNetworkType': '5G NR',
          'voiceNetworkType': 'LTE',
          'dataState': 'CONNECTED',
          'signalStrengthLevel': 4,
          'signalStrengthDbm': -85,
          'signalStrengths': <Map<String, Object?>>[
            <String, Object?>{'networkType': '5G NR', 'dbm': -85, 'level': 4},
            <String, Object?>{'networkType': 'LTE', 'dbm': -95, 'level': 3},
          ],
        },
      ],
    },
    'bluetooth': <String, Object?>{
      'supported': true,
      'enabled': true,
      'bondedDevices': <Map<String, Object?>>[
        <String, Object?>{'name': 'Example Headphones', 'type': 'CLASSIC'},
      ],
      'connectedDevices': <Map<String, Object?>>[
        <String, Object?>{'profile': 'A2DP', 'name': 'Example Headphones'},
      ],
    },
    'location': <String, Object?>{
      'locationEnabled': true,
      'gpsProviderEnabled': true,
      'networkProviderEnabled': true,
      'passiveProviderEnabled': true,
      'providers': <String>['gps', 'network', 'passive'],
      'locations': <Map<String, Object?>>[
        <String, Object?>{
          'provider': 'gps',
          'latitude': 51.5074,
          'longitude': -0.1278,
          'accuracyMeters': 5.0,
          'altitudeMeters': 12.0,
          'speedMetersPerSecond': 0.0,
          'bearingDegrees': 90.0,
          'timestampMillis': 1700000000000,
          'mocked': false,
        },
      ],
      'gnss': <String, Object?>{
        'satelliteCount': 12,
        'usedInFixCount': 8,
        'constellationCounts': <String, int>{'GPS': 6, 'GALILEO': 6},
        'averageCn0DbHz': 31.5,
        'constellationAverageCn0DbHz': <String, double>{
          'GPS': 33.2,
          'GALILEO': 29.8,
        },
      },
    },
  };
}

/// Parses [sampleSnapshotMap] into the typed model used by the widgets.
ConnectivitySnapshot sampleSnapshot({
  bool fineLocationGranted = true,
  bool coarseLocationGranted = true,
  bool phoneStateGranted = true,
  bool bluetoothConnectGranted = true,
  bool bluetoothConnectRequired = true,
}) {
  return ConnectivitySnapshot.fromMap(
    sampleSnapshotMap(
      fineLocationGranted: fineLocationGranted,
      coarseLocationGranted: coarseLocationGranted,
      phoneStateGranted: phoneStateGranted,
      bluetoothConnectGranted: bluetoothConnectGranted,
      bluetoothConnectRequired: bluetoothConnectRequired,
    ),
  );
}
