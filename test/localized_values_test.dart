import 'package:andoconn/l10n/generated/app_localizations.dart';
import 'package:andoconn/ui/localized_values.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final AppLocalizations l10n = lookupAppLocalizations(const Locale('en'));

  test('localizeBoolean maps true, false, and null', () {
    expect(localizeBoolean(l10n, true), l10n.yes);
    expect(localizeBoolean(l10n, false), l10n.no);
    expect(localizeBoolean(l10n, null), isNull);
  });

  test('localizeSimType maps embedded, physical, and unavailable', () {
    expect(localizeSimType(l10n, true), l10n.simTypeEsim);
    expect(localizeSimType(l10n, false), l10n.simTypePhysicalSim);
    expect(localizeSimType(l10n, null), isNull);
  });

  test('localizeProviderName maps known providers and keeps other values', () {
    final Map<String, String> expected = <String, String>{
      'gps': l10n.gpsProviderLabel,
      'network': l10n.networkProviderLabel,
      'passive': l10n.passiveProviderLabel,
      'fused': l10n.fusedProviderLabel,
    };
    expected.forEach((String token, String label) {
      expect(localizeProviderName(l10n, token), label);
    });
    expect(localizeProviderName(l10n, 'vendor_provider'), 'vendor_provider');
    expect(localizeProviderName(l10n, null), isNull);
  });

  test('localizeTransportName maps every transport token', () {
    final Map<String, String> expected = <String, String>{
      'WIFI': l10n.transportWifi,
      'CELLULAR': l10n.transportCellular,
      'ETHERNET': l10n.transportEthernet,
      'VPN': l10n.transportVpn,
      'BLUETOOTH': l10n.transportBluetooth,
      'WIFI_AWARE': l10n.transportWifiAware,
      'LOWPAN': l10n.transportLowPan,
      'USB': l10n.transportUsb,
      'SATELLITE': l10n.transportSatellite,
      'THREAD': l10n.transportThread,
    };
    expected.forEach((String token, String label) {
      expect(localizeTransportName(l10n, token), label);
    });
    expect(localizeTransportName(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeTransportName(l10n, null), isNull);
  });

  test('localizeWifiBand maps every band token', () {
    final Map<String, String> expected = <String, String>{
      'BAND_2_4_GHZ': l10n.wifiBand24Ghz,
      'BAND_5_GHZ': l10n.wifiBand5Ghz,
      'BAND_6_GHZ': l10n.wifiBand6Ghz,
      'BAND_60_GHZ': l10n.wifiBand60Ghz,
    };
    expected.forEach((String token, String label) {
      expect(localizeWifiBand(l10n, token), label);
    });
    expect(localizeWifiBand(l10n, 'BAND_OTHER'), 'BAND_OTHER');
    expect(localizeWifiBand(l10n, null), isNull);
  });

  test('localizeWifiStandard maps every standard token', () {
    final Map<String, String> expected = <String, String>{
      'LEGACY': l10n.wifiStandardLegacy,
      '11N': l10n.wifiStandard11n,
      '11AC': l10n.wifiStandard11ac,
      '11AX': l10n.wifiStandard11ax,
      '11AD': l10n.wifiStandard11ad,
      '11BE': l10n.wifiStandard11be,
    };
    expected.forEach((String token, String label) {
      expect(localizeWifiStandard(l10n, token), label);
    });
    expect(localizeWifiStandard(l10n, '11FUTURE'), '11FUTURE');
    expect(localizeWifiStandard(l10n, null), isNull);
  });

  test('localizeWifiSecurityType maps every security token', () {
    final Map<String, String> expected = <String, String>{
      'OPEN': l10n.wifiSecurityOpen,
      'WEP': l10n.wifiSecurityWep,
      'PSK': l10n.wifiSecurityPsk,
      'EAP': l10n.wifiSecurityEap,
      'SAE': l10n.wifiSecuritySae,
      'OWE': l10n.wifiSecurityOwe,
      'OSEN': l10n.wifiSecurityOsen,
      'WAPI_PSK': l10n.wifiSecurityWapiPsk,
      'WAPI_CERT': l10n.wifiSecurityWapiCert,
      'EAP_WPA3_ENTERPRISE': l10n.wifiSecurityEapWpa3Enterprise,
      'EAP_WPA3_ENTERPRISE_192_BIT': l10n.wifiSecurityEapWpa3Enterprise192Bit,
      'PASSPOINT_R1_R2': l10n.wifiSecurityPasspointR1R2,
      'PASSPOINT_R3': l10n.wifiSecurityPasspointR3,
      'DPP': l10n.wifiSecurityDpp,
    };
    expected.forEach((String token, String label) {
      expect(localizeWifiSecurityType(l10n, token), label);
    });
    expect(localizeWifiSecurityType(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeWifiSecurityType(l10n, null), isNull);
  });

  test('localizeConstellationName maps every constellation token', () {
    final Map<String, String> expected = <String, String>{
      'GPS': l10n.constellationGps,
      'GLONASS': l10n.constellationGlonass,
      'BEIDOU': l10n.constellationBeidou,
      'GALILEO': l10n.constellationGalileo,
      'QZSS': l10n.constellationQzss,
      'SBAS': l10n.constellationSbas,
      'NAVIC': l10n.constellationNavic,
      'UNKNOWN': l10n.constellationUnknown,
      'OTHER': l10n.constellationOther,
    };
    expected.forEach((String token, String label) {
      expect(localizeConstellationName(l10n, token), label);
    });
    expect(localizeConstellationName(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeConstellationName(l10n, null), isNull);
  });

  test('localizeSimState maps every SIM state token', () {
    final Map<String, String> expected = <String, String>{
      'ABSENT': l10n.simStateAbsent,
      'PIN_REQUIRED': l10n.simStatePinRequired,
      'PUK_REQUIRED': l10n.simStatePukRequired,
      'NETWORK_LOCKED': l10n.simStateNetworkLocked,
      'READY': l10n.simStateReady,
      'NOT_READY': l10n.simStateNotReady,
      'PERM_DISABLED': l10n.simStatePermDisabled,
      'CARD_IO_ERROR': l10n.simStateCardIoError,
      'CARD_RESTRICTED': l10n.simStateCardRestricted,
      'UNKNOWN': l10n.simStateUnknown,
    };
    expected.forEach((String token, String label) {
      expect(localizeSimState(l10n, token), label);
    });
    expect(localizeSimState(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeSimState(l10n, null), isNull);
  });

  test('localizeDataState maps every data state token', () {
    final Map<String, String> expected = <String, String>{
      'DISCONNECTED': l10n.dataStateDisconnected,
      'CONNECTING': l10n.dataStateConnecting,
      'CONNECTED': l10n.dataStateConnected,
      'SUSPENDED': l10n.dataStateSuspended,
      'DISCONNECTING': l10n.dataStateDisconnecting,
      'HANDOVER_IN_PROGRESS': l10n.dataStateHandoverInProgress,
      'UNKNOWN': l10n.dataStateUnknown,
    };
    expected.forEach((String token, String label) {
      expect(localizeDataState(l10n, token), label);
    });
    expect(localizeDataState(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeDataState(l10n, null), isNull);
  });

  test('localizeBluetoothProfile maps every profile token', () {
    final Map<String, String> expected = <String, String>{
      'HEADSET': l10n.bluetoothProfileHeadset,
      'A2DP': l10n.bluetoothProfileA2dp,
      'HEALTH': l10n.bluetoothProfileHealth,
      'GATT': l10n.bluetoothProfileGatt,
      'GATT_SERVER': l10n.bluetoothProfileGattServer,
      'HID_DEVICE': l10n.bluetoothProfileHidDevice,
      'SAP': l10n.bluetoothProfileSap,
    };
    expected.forEach((String token, String label) {
      expect(localizeBluetoothProfile(l10n, token), label);
    });
    expect(localizeBluetoothProfile(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeBluetoothProfile(l10n, null), isNull);
  });

  test('localizeBluetoothDeviceType maps every device type token', () {
    final Map<String, String> expected = <String, String>{
      'CLASSIC': l10n.bluetoothDeviceTypeClassic,
      'LOW_ENERGY': l10n.bluetoothDeviceTypeLowEnergy,
      'DUAL': l10n.bluetoothDeviceTypeDual,
      'UNKNOWN': l10n.bluetoothDeviceTypeUnknown,
    };
    expected.forEach((String token, String label) {
      expect(localizeBluetoothDeviceType(l10n, token), label);
    });
    expect(localizeBluetoothDeviceType(l10n, 'FUTURE'), 'FUTURE');
    expect(localizeBluetoothDeviceType(l10n, null), isNull);
  });
}
