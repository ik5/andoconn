import '../l10n/generated/app_localizations.dart';

/// Translates stable tokens from Kotlin and Dart models into user-visible text.
///
/// Kotlin sends values such as `WIFI`, `SAE`, or `CONNECTED` so the native
/// layer does not contain UI language. Each function keeps an unknown token
/// unchanged, which makes a future Android value visible instead of blank while
/// a translation is added. `null` always means "not available".

String? localizeBoolean(AppLocalizations localizations, bool? value) {
  return switch (value) {
    null => null,
    true => localizations.yes,
    false => localizations.no,
  };
}

String? localizeSimType(AppLocalizations localizations, bool? isEmbedded) {
  return switch (isEmbedded) {
    null => null,
    true => localizations.simTypeEsim,
    false => localizations.simTypePhysicalSim,
  };
}

String? localizeProviderName(AppLocalizations localizations, String? provider) {
  return switch (provider) {
    null => null,
    'gps' => localizations.gpsProviderLabel,
    'network' => localizations.networkProviderLabel,
    'passive' => localizations.passiveProviderLabel,
    'fused' => localizations.fusedProviderLabel,
    _ => provider,
  };
}

String? localizeTransportName(
  AppLocalizations localizations,
  String? transport,
) {
  return switch (transport) {
    null => null,
    'WIFI' => localizations.transportWifi,
    'CELLULAR' => localizations.transportCellular,
    'ETHERNET' => localizations.transportEthernet,
    'VPN' => localizations.transportVpn,
    'BLUETOOTH' => localizations.transportBluetooth,
    'WIFI_AWARE' => localizations.transportWifiAware,
    'LOWPAN' => localizations.transportLowPan,
    'USB' => localizations.transportUsb,
    'SATELLITE' => localizations.transportSatellite,
    'THREAD' => localizations.transportThread,
    _ => transport,
  };
}

String? localizeWifiBand(AppLocalizations localizations, String? bandToken) {
  return switch (bandToken) {
    null => null,
    'BAND_2_4_GHZ' => localizations.wifiBand24Ghz,
    'BAND_5_GHZ' => localizations.wifiBand5Ghz,
    'BAND_6_GHZ' => localizations.wifiBand6Ghz,
    'BAND_60_GHZ' => localizations.wifiBand60Ghz,
    _ => bandToken,
  };
}

String? localizeWifiStandard(
  AppLocalizations localizations,
  String? standardToken,
) {
  return switch (standardToken) {
    null => null,
    'LEGACY' => localizations.wifiStandardLegacy,
    '11N' => localizations.wifiStandard11n,
    '11AC' => localizations.wifiStandard11ac,
    '11AX' => localizations.wifiStandard11ax,
    '11AD' => localizations.wifiStandard11ad,
    '11BE' => localizations.wifiStandard11be,
    _ => standardToken,
  };
}

String? localizeWifiSecurityType(
  AppLocalizations localizations,
  String? securityToken,
) {
  return switch (securityToken) {
    null => null,
    'OPEN' => localizations.wifiSecurityOpen,
    'WEP' => localizations.wifiSecurityWep,
    'PSK' => localizations.wifiSecurityPsk,
    'EAP' => localizations.wifiSecurityEap,
    'SAE' => localizations.wifiSecuritySae,
    'OWE' => localizations.wifiSecurityOwe,
    'OSEN' => localizations.wifiSecurityOsen,
    'WAPI_PSK' => localizations.wifiSecurityWapiPsk,
    'WAPI_CERT' => localizations.wifiSecurityWapiCert,
    'EAP_WPA3_ENTERPRISE' => localizations.wifiSecurityEapWpa3Enterprise,
    'EAP_WPA3_ENTERPRISE_192_BIT' =>
      localizations.wifiSecurityEapWpa3Enterprise192Bit,
    'PASSPOINT_R1_R2' => localizations.wifiSecurityPasspointR1R2,
    'PASSPOINT_R3' => localizations.wifiSecurityPasspointR3,
    'DPP' => localizations.wifiSecurityDpp,
    _ => securityToken,
  };
}

String? localizeConstellationName(
  AppLocalizations localizations,
  String? constellationToken,
) {
  return switch (constellationToken) {
    null => null,
    'GPS' => localizations.constellationGps,
    'GLONASS' => localizations.constellationGlonass,
    'BEIDOU' => localizations.constellationBeidou,
    'GALILEO' => localizations.constellationGalileo,
    'QZSS' => localizations.constellationQzss,
    'SBAS' => localizations.constellationSbas,
    'NAVIC' => localizations.constellationNavic,
    'UNKNOWN' => localizations.constellationUnknown,
    'OTHER' => localizations.constellationOther,
    _ => constellationToken,
  };
}

String? localizeSimState(AppLocalizations localizations, String? token) {
  return switch (token) {
    null => null,
    'ABSENT' => localizations.simStateAbsent,
    'PIN_REQUIRED' => localizations.simStatePinRequired,
    'PUK_REQUIRED' => localizations.simStatePukRequired,
    'NETWORK_LOCKED' => localizations.simStateNetworkLocked,
    'READY' => localizations.simStateReady,
    'NOT_READY' => localizations.simStateNotReady,
    'PERM_DISABLED' => localizations.simStatePermDisabled,
    'CARD_IO_ERROR' => localizations.simStateCardIoError,
    'CARD_RESTRICTED' => localizations.simStateCardRestricted,
    'UNKNOWN' => localizations.simStateUnknown,
    _ => token,
  };
}

String? localizeDataState(AppLocalizations localizations, String? token) {
  return switch (token) {
    null => null,
    'DISCONNECTED' => localizations.dataStateDisconnected,
    'CONNECTING' => localizations.dataStateConnecting,
    'CONNECTED' => localizations.dataStateConnected,
    'SUSPENDED' => localizations.dataStateSuspended,
    'DISCONNECTING' => localizations.dataStateDisconnecting,
    'HANDOVER_IN_PROGRESS' => localizations.dataStateHandoverInProgress,
    'UNKNOWN' => localizations.dataStateUnknown,
    _ => token,
  };
}

String? localizeBluetoothProfile(
  AppLocalizations localizations,
  String? token,
) {
  return switch (token) {
    null => null,
    'HEADSET' => localizations.bluetoothProfileHeadset,
    'A2DP' => localizations.bluetoothProfileA2dp,
    'HEALTH' => localizations.bluetoothProfileHealth,
    'GATT' => localizations.bluetoothProfileGatt,
    'GATT_SERVER' => localizations.bluetoothProfileGattServer,
    'HID_DEVICE' => localizations.bluetoothProfileHidDevice,
    'SAP' => localizations.bluetoothProfileSap,
    _ => token,
  };
}

String? localizeBluetoothDeviceType(
  AppLocalizations localizations,
  String? token,
) {
  return switch (token) {
    null => null,
    'CLASSIC' => localizations.bluetoothDeviceTypeClassic,
    'LOW_ENERGY' => localizations.bluetoothDeviceTypeLowEnergy,
    'DUAL' => localizations.bluetoothDeviceTypeDual,
    'UNKNOWN' => localizations.bluetoothDeviceTypeUnknown,
    _ => token,
  };
}
