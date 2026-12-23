import 'package:andoconn/connectivity/connectivity_models.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/sample_snapshot.dart';

void main() {
  group('ConnectivitySnapshot.fromMap', () {
    test('parses every section and value from a complete native map', () {
      final ConnectivitySnapshot snapshot = sampleSnapshot();

      expect(snapshot.permissions.fineLocationGranted, isTrue);
      expect(snapshot.permissions.coarseLocationGranted, isTrue);
      expect(snapshot.permissions.phoneStateGranted, isTrue);
      expect(snapshot.permissions.bluetoothConnectRequired, isTrue);
      expect(snapshot.permissions.bluetoothConnectGranted, isTrue);

      expect(snapshot.overview.airplaneMode, isFalse);
      expect(snapshot.overview.dataSaverEnabled, isFalse);
      expect(snapshot.overview.defaultDataSubscriptionId, 1);
      expect(snapshot.overview.networks, hasLength(1));
      expect(snapshot.overview.androidVersion, '15');
      expect(snapshot.overview.apiLevel, 35);
      expect(snapshot.overview.securityPatchLevel, '2025-01-05');
      expect(snapshot.overview.deviceFeatures.wifi, isTrue);
      expect(snapshot.overview.deviceFeatures.telephony, isTrue);
      expect(snapshot.overview.deviceFeatures.bluetooth, isTrue);
      expect(snapshot.overview.deviceFeatures.gps, isTrue);
      expect(snapshot.overview.deviceFeatures.esim, isTrue);

      final NetworkSnapshot network = snapshot.overview.defaultNetwork!;
      expect(network.isDefault, isTrue);
      expect(network.interfaceName, 'wlan0');
      expect(network.transports, <String>['WIFI']);
      expect(network.internet, isTrue);
      expect(network.validated, isTrue);
      expect(network.captivePortal, isFalse);
      expect(network.metered, isFalse);
      expect(network.linkAddresses, <String>['192.168.1.23/24']);
      expect(network.routes.single.destination, '0.0.0.0/0');
      expect(network.routes.single.gateway, '192.168.1.1');
      expect(network.routes.single.interfaceName, 'wlan0');
      expect(network.dnsServers, <String>['192.168.1.1']);
      expect(network.searchDomains, <String>['lan']);
      expect(network.privateDnsActive, isFalse);
      expect(network.downstreamBandwidthKbps, 866000);
      expect(network.upstreamBandwidthKbps, 433000);
      expect(network.privateDnsHostname, isNull);
      expect(network.httpProxy, isNull);

      final NetworkInterfaceSnapshot interface =
          snapshot.networkInterfaces.single;
      expect(interface.name, 'wlan0');
      expect(interface.isUp, isTrue);
      expect(interface.maximumTransmissionUnit, 1500);
      expect(interface.addresses, <String>['192.168.1.23']);

      final WifiSnapshot wifi = snapshot.wifi;
      expect(wifi.enabled, isTrue);
      expect(wifi.networkName, 'Home Wi-Fi');
      expect(wifi.signalStrengthDbm, -55);
      expect(wifi.linkSpeedMbps, 433);
      expect(wifi.receiveLinkSpeedMbps, 433);
      expect(wifi.transmitLinkSpeedMbps, 433);
      expect(wifi.frequencyMhz, 5180);
      expect(wifi.channel, 36);
      expect(wifi.band, 'BAND_5_GHZ');
      expect(wifi.standard, '11AC');
      expect(wifi.securityType, 'SAE');

      expect(snapshot.cellular.defaultDataSubscriptionId, 1);
      expect(snapshot.cellular.dataEnabled, isTrue);
      final SimSnapshot sim = snapshot.cellular.sims.single;
      expect(sim.subscriptionId, 1);
      expect(sim.slotIndex, 0);
      expect(sim.isEmbedded, isFalse);
      expect(sim.carrierName, 'Example Mobile');
      expect(sim.displayName, 'Example Mobile');
      expect(sim.mobileCountryCode, '310');
      expect(sim.mobileNetworkCode, '260');
      expect(sim.countryIso, 'us');
      expect(sim.roaming, isFalse);
      expect(sim.isDefaultDataSubscription, isTrue);
      expect(sim.simState, 'READY');
      expect(sim.dataNetworkType, '5G NR');
      expect(sim.voiceNetworkType, 'LTE');
      expect(sim.dataState, 'CONNECTED');
      expect(sim.signalStrengthLevel, 4);
      expect(sim.signalStrengthDbm, -85);
      expect(sim.signalStrengths, hasLength(2));
      expect(sim.signalStrengths.first.networkType, '5G NR');
      expect(sim.signalStrengths.first.dbm, -85);
      expect(sim.signalStrengths.last.networkType, 'LTE');
      expect(sim.signalStrengths.last.level, 3);

      expect(snapshot.bluetooth.supported, isTrue);
      expect(snapshot.bluetooth.enabled, isTrue);
      expect(
        snapshot.bluetooth.bondedDevices.single.name,
        'Example Headphones',
      );
      expect(snapshot.bluetooth.bondedDevices.single.type, 'CLASSIC');
      expect(snapshot.bluetooth.connectedDevices.single.profile, 'A2DP');
      expect(
        snapshot.bluetooth.connectedDevices.single.name,
        'Example Headphones',
      );

      final LocationSnapshot location = snapshot.location;
      expect(location.locationEnabled, isTrue);
      expect(location.gpsProviderEnabled, isTrue);
      expect(location.networkProviderEnabled, isTrue);
      expect(location.passiveProviderEnabled, isTrue);
      expect(location.providers, <String>['gps', 'network', 'passive']);
      final LocationFixSnapshot fix = location.locations.single;
      expect(fix.provider, 'gps');
      expect(fix.latitude, 51.5074);
      expect(fix.longitude, -0.1278);
      expect(fix.accuracyMeters, 5.0);
      expect(fix.altitudeMeters, 12.0);
      expect(fix.speedMetersPerSecond, 0.0);
      expect(fix.bearingDegrees, 90.0);
      expect(fix.timestampMillis, 1700000000000);
      expect(fix.mocked, isFalse);
      expect(location.gnss!.satelliteCount, 12);
      expect(location.gnss!.usedInFixCount, 8);
      expect(location.gnss!.constellationCounts, <String, int>{
        'GPS': 6,
        'GALILEO': 6,
      });
      expect(location.gnss!.averageCn0DbHz, 31.5);
      expect(location.gnss!.constellationAverageCn0DbHz['GPS'], 33.2);
    });

    test('parses an eSIM flag and leaves it null when unavailable', () {
      final Map<String, Object?> map = sampleSnapshotMap();
      final Map<String, Object?> cellular =
          map['cellular']! as Map<String, Object?>;
      final List<Map<String, Object?>> sims =
          cellular['sims']! as List<Map<String, Object?>>;
      final Map<String, Object?> sim = sims.single;

      sim['isEmbedded'] = true;
      expect(
        ConnectivitySnapshot.fromMap(map).cellular.sims.single.isEmbedded,
        isTrue,
      );

      sim['isEmbedded'] = null;
      expect(
        ConnectivitySnapshot.fromMap(map).cellular.sims.single.isEmbedded,
        isNull,
      );
    });

    test('uses safe defaults when the native map is empty', () {
      final ConnectivitySnapshot snapshot = ConnectivitySnapshot.fromMap(
        <String, dynamic>{},
      );

      expect(snapshot.permissions.fineLocationGranted, isFalse);
      expect(snapshot.permissions.coarseLocationGranted, isFalse);
      expect(snapshot.permissions.hasAnyLocationPermission, isFalse);
      expect(snapshot.permissions.hasBluetoothPermission, isTrue);
      expect(snapshot.overview.airplaneMode, isNull);
      expect(snapshot.overview.defaultNetwork, isNull);
      expect(snapshot.overview.networks, isEmpty);
      expect(snapshot.overview.androidVersion, isNull);
      expect(snapshot.overview.apiLevel, isNull);
      expect(snapshot.overview.securityPatchLevel, isNull);
      expect(snapshot.overview.deviceFeatures.wifi, isNull);
      expect(snapshot.overview.deviceFeatures.esim, isNull);
      expect(snapshot.networkInterfaces, isEmpty);
      expect(snapshot.wifi.enabled, isNull);
      expect(snapshot.wifi.networkName, isNull);
      expect(snapshot.cellular.dataEnabled, isNull);
      expect(snapshot.cellular.sims, isEmpty);
      expect(snapshot.bluetooth.supported, isFalse);
      expect(snapshot.bluetooth.bondedDevices, isEmpty);
      expect(snapshot.location.locationEnabled, isNull);
      expect(snapshot.location.locations, isEmpty);
      expect(snapshot.location.gnss, isNull);
    });

    test('ignores values with unexpected types instead of throwing', () {
      final Map<String, dynamic> malformedMap = <String, dynamic>{
        'permissions': 'not a map',
        'overview': <String, dynamic>{
          'airplaneMode': 'yes',
          'networks': 'not a list',
          'defaultDataSubscriptionId': '1',
        },
        'networkInterfaces': <Object?>[
          <String, dynamic>{
            'name': 123,
            'addresses': <Object?>['192.168.1.2', 42, null],
          },
          'not a map',
        ],
        'wifi': <String, dynamic>{
          'enabled': 1,
          'signalStrengthDbm': 42.9,
          'frequencyMhz': '5180',
        },
        'cellular': null,
        'bluetooth': <String, dynamic>{
          'supported': 'true',
          'bondedDevices': <Object?>[
            <String, dynamic>{'name': 7, 'type': null},
          ],
        },
        'location': <String, dynamic>{
          'providers': <Object?>['gps', 5],
          'gnss': <String, dynamic>{
            'satelliteCount': 12.8,
            'usedInFixCount': '8',
            'constellationCounts': <String, dynamic>{
              'GPS': 6,
              'BROKEN': 'many',
              'GLONASS': 3.9,
            },
          },
        },
      };

      final ConnectivitySnapshot snapshot = ConnectivitySnapshot.fromMap(
        malformedMap,
      );

      expect(snapshot.permissions.fineLocationGranted, isFalse);
      expect(snapshot.overview.airplaneMode, isNull);
      expect(snapshot.overview.defaultDataSubscriptionId, isNull);
      expect(snapshot.overview.networks, isEmpty);
      expect(snapshot.networkInterfaces, hasLength(2));
      expect(snapshot.networkInterfaces.first.name, '');
      expect(snapshot.networkInterfaces.first.addresses, <String>[
        '192.168.1.2',
      ]);
      expect(snapshot.networkInterfaces.last.name, '');
      expect(snapshot.wifi.enabled, isNull);
      expect(snapshot.wifi.signalStrengthDbm, 42);
      expect(snapshot.wifi.frequencyMhz, isNull);
      expect(snapshot.cellular.dataEnabled, isNull);
      expect(snapshot.cellular.sims, isEmpty);
      expect(snapshot.bluetooth.supported, isFalse);
      expect(snapshot.bluetooth.bondedDevices.single.name, isNull);
      expect(snapshot.location.providers, <String>['gps']);
      expect(snapshot.location.gnss!.satelliteCount, 12);
      expect(snapshot.location.gnss!.usedInFixCount, isNull);
      expect(snapshot.location.gnss!.constellationCounts, <String, int>{
        'GPS': 6,
        'GLONASS': 3,
      });
    });

    test('keeps multiple networks, routes, and fixes in order', () {
      final Map<String, Object?> map = sampleSnapshotMap();
      final Map<String, Object?> overview =
          map['overview']! as Map<String, Object?>;
      overview['networks'] = <Map<String, Object?>>[
        <String, Object?>{
          'isDefault': true,
          'transports': <String>['WIFI'],
        },
        <String, Object?>{
          'isDefault': false,
          'transports': <String>['CELLULAR'],
        },
      ];
      final Map<String, Object?> location =
          map['location']! as Map<String, Object?>;
      location['locations'] = <Map<String, Object?>>[
        <String, Object?>{'provider': 'network', 'latitude': 1},
        <String, Object?>{'provider': 'gps', 'latitude': 2},
      ];

      final ConnectivitySnapshot snapshot = ConnectivitySnapshot.fromMap(map);

      expect(snapshot.overview.networks, hasLength(2));
      expect(snapshot.overview.networks.last.transports, <String>['CELLULAR']);
      expect(snapshot.overview.networks.last.isDefault, isFalse);
      expect(snapshot.location.locations, hasLength(2));
      expect(snapshot.location.locations.last.provider, 'gps');
    });
  });

  group('PermissionSnapshot helpers', () {
    test('location permission is true for approximate or precise access', () {
      const PermissionSnapshot none = PermissionSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: false,
        phoneStateGranted: false,
        bluetoothConnectRequired: true,
        bluetoothConnectGranted: false,
      );
      const PermissionSnapshot approximate = PermissionSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: true,
        phoneStateGranted: false,
        bluetoothConnectRequired: true,
        bluetoothConnectGranted: false,
      );
      const PermissionSnapshot precise = PermissionSnapshot(
        fineLocationGranted: true,
        coarseLocationGranted: false,
        phoneStateGranted: false,
        bluetoothConnectRequired: true,
        bluetoothConnectGranted: false,
      );

      expect(none.hasAnyLocationPermission, isFalse);
      expect(approximate.hasAnyLocationPermission, isTrue);
      expect(approximate.hasWirelessNetworkPermission, isFalse);
      expect(precise.hasAnyLocationPermission, isTrue);
      expect(precise.hasWirelessNetworkPermission, isTrue);
    });

    test('Bluetooth permission is only required when Android asks for it', () {
      const PermissionSnapshot legacyNotGranted = PermissionSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: false,
        phoneStateGranted: false,
        bluetoothConnectRequired: false,
        bluetoothConnectGranted: false,
      );
      const PermissionSnapshot requiredNotGranted = PermissionSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: false,
        phoneStateGranted: false,
        bluetoothConnectRequired: true,
        bluetoothConnectGranted: false,
      );
      const PermissionSnapshot requiredGranted = PermissionSnapshot(
        fineLocationGranted: false,
        coarseLocationGranted: false,
        phoneStateGranted: false,
        bluetoothConnectRequired: true,
        bluetoothConnectGranted: true,
      );

      expect(legacyNotGranted.hasBluetoothPermission, isTrue);
      expect(requiredNotGranted.hasBluetoothPermission, isFalse);
      expect(requiredGranted.hasBluetoothPermission, isTrue);
    });
  });
}
