import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';

/// Returns the plain-language explanation for a dashboard row label, or `null`
/// when the label has no glossary entry.
String? glossaryDescriptionForLabel(
  AppLocalizations localizations,
  String label,
) {
  final Map<String, String> descriptions = <String, String>{
    localizations.airplaneModeLabel: localizations.glossaryAirplaneMode,
    localizations.dataSaverLabel: localizations.glossaryDataSaver,
    localizations.defaultNetworkLabel: localizations.glossaryDefaultNetwork,
    localizations.defaultDataSubscriptionLabel:
        localizations.glossaryDefaultDataSubscription,
    localizations.defaultDataSimLabel: localizations.glossaryDefaultDataSim,
    localizations.androidVersionLabel: localizations.glossaryAndroidVersion,
    localizations.apiLevelLabel: localizations.glossaryApiLevel,
    localizations.securityPatchLabel: localizations.glossarySecurityPatch,
    localizations.wifiHardwareLabel: localizations.glossaryWifiHardware,
    localizations.telephonyHardwareLabel:
        localizations.glossaryTelephonyHardware,
    localizations.bluetoothHardwareLabel:
        localizations.glossaryBluetoothHardware,
    localizations.gpsHardwareLabel: localizations.glossaryGpsHardware,
    localizations.esimCapableLabel: localizations.glossaryEsimCapable,
    localizations.transportsLabel: localizations.glossaryTransports,
    localizations.internetCapabilityLabel:
        localizations.glossaryInternetCapability,
    localizations.validatedCapabilityLabel:
        localizations.glossaryValidatedInternet,
    localizations.captivePortalLabel: localizations.glossaryCaptivePortal,
    localizations.meteredLabel: localizations.glossaryMetered,
    localizations.interfaceNameLabel: localizations.glossaryInterfaceName,
    localizations.linkAddressesLabel: localizations.glossaryLocalAddresses,
    localizations.routesLabel: localizations.glossaryRoutes,
    localizations.dnsServersLabel: localizations.glossaryDnsServers,
    localizations.searchDomainsLabel: localizations.glossarySearchDomains,
    localizations.privateDnsLabel: localizations.glossaryPrivateDnsActive,
    localizations.privateDnsHostnameLabel:
        localizations.glossaryPrivateDnsHostname,
    localizations.httpProxyLabel: localizations.glossaryHttpProxy,
    localizations.downstreamBandwidthLabel:
        localizations.glossaryDownstreamBandwidth,
    localizations.upstreamBandwidthLabel:
        localizations.glossaryUpstreamBandwidth,
    localizations.interfaceUpLabel: localizations.glossaryInterfaceUp,
    localizations.interfaceMtuLabel: localizations.glossaryMtu,
    localizations.interfaceAddressesLabel:
        localizations.glossaryInterfaceAddresses,
    localizations.wifiEnabledLabel: localizations.glossaryWifiEnabled,
    localizations.ssidLabel: localizations.glossarySsid,
    localizations.signalStrengthLabel: localizations.glossaryWifiSignalStrength,
    localizations.linkSpeedLabel: localizations.glossaryLinkSpeed,
    localizations.receiveLinkSpeedLabel: localizations.glossaryReceiveLinkSpeed,
    localizations.transmitLinkSpeedLabel:
        localizations.glossaryTransmitLinkSpeed,
    localizations.frequencyLabel: localizations.glossaryFrequency,
    localizations.channelLabel: localizations.glossaryChannel,
    localizations.bandLabel: localizations.glossaryBand,
    localizations.wifiStandardLabel: localizations.glossaryWifiStandard,
    localizations.securityTypeLabel: localizations.glossaryWifiSecurity,
    localizations.cellularDataEnabledLabel:
        localizations.glossaryCellularDataEnabled,
    localizations.carrierNameLabel: localizations.glossaryCarrierName,
    localizations.displayNameLabel: localizations.glossaryDisplayName,
    localizations.subscriptionIdLabel: localizations.glossarySubscriptionId,
    localizations.simSlotLabel: localizations.glossarySimSlot,
    localizations.simTypeLabel: localizations.glossarySimType,
    localizations.mobileCountryCodeLabel: localizations.glossaryMcc,
    localizations.mobileNetworkCodeLabel: localizations.glossaryMnc,
    localizations.countryIsoLabel: localizations.glossaryCountryIso,
    localizations.roamingLabel: localizations.glossaryRoaming,
    localizations.simStateLabel: localizations.glossarySimState,
    localizations.dataNetworkTypeLabel: localizations.glossaryDataNetworkType,
    localizations.voiceNetworkTypeLabel: localizations.glossaryVoiceNetworkType,
    localizations.dataStateLabel: localizations.glossaryDataState,
    localizations.signalLevelLabel: localizations.glossarySignalLevel,
    localizations.bluetoothSupportedLabel:
        localizations.glossaryBluetoothSupported,
    localizations.bluetoothEnabledLabel: localizations.glossaryBluetoothEnabled,
    localizations.deviceNameLabel: localizations.glossaryDeviceName,
    localizations.deviceTypeLabel: localizations.glossaryDeviceType,
    localizations.profileLabel: localizations.glossaryProfile,
    localizations.locationServicesLabel: localizations.glossaryLocationServices,
    localizations.gpsProviderLabel: localizations.glossaryGpsProvider,
    localizations.networkProviderLabel: localizations.glossaryNetworkProvider,
    localizations.passiveProviderLabel: localizations.glossaryPassiveProvider,
    localizations.providersLabel: localizations.glossaryEnabledProviders,
    localizations.providerLabel: localizations.glossaryProvider,
    localizations.latitudeLabel: localizations.glossaryLatitude,
    localizations.longitudeLabel: localizations.glossaryLongitude,
    localizations.accuracyLabel: localizations.glossaryAccuracy,
    localizations.altitudeLabel: localizations.glossaryAltitude,
    localizations.speedLabel: localizations.glossarySpeed,
    localizations.bearingLabel: localizations.glossaryBearing,
    localizations.fixTimeLabel: localizations.glossaryFixTime,
    localizations.averageCn0Label: localizations.glossaryAverageCn0,
    localizations.constellationAverageCn0Label:
        localizations.glossaryConstellationAverageCn0,
    localizations.mockLocationLabel: localizations.glossaryMockLocation,
    localizations.satellitesVisibleLabel:
        localizations.glossarySatellitesVisible,
    localizations.satellitesUsedLabel: localizations.glossarySatellitesUsed,
    localizations.constellationsLabel: localizations.glossaryConstellations,
    localizations.ipv4AddressLabel: localizations.glossaryIpv4Address,
    localizations.ipv6AddressLabel: localizations.glossaryIpv6Address,
  };
  descriptions.putIfAbsent(
    localizations.signalDbmLabel,
    () => localizations.glossaryWifiSignalStrength,
  );
  return descriptions[label];
}

/// Returns the explanation for a technical displayed value, or `null` when the
/// value is not a recognised term.
String? glossaryDescriptionForValue(
  AppLocalizations localizations,
  String value,
) {
  final Map<String, String> descriptions = <String, String>{
    // Network transports
    localizations.transportWifi: localizations.glossaryTransportWifi,
    localizations.transportCellular: localizations.glossaryTransportCellular,
    localizations.transportEthernet: localizations.glossaryTransportEthernet,
    localizations.transportVpn: localizations.glossaryTransportVpn,
    localizations.transportBluetooth: localizations.glossaryTransportBluetooth,
    localizations.transportWifiAware: localizations.glossaryTransportWifiAware,
    localizations.transportLowPan: localizations.glossaryTransportLowPan,
    localizations.transportUsb: localizations.glossaryTransportUsb,
    localizations.transportSatellite: localizations.glossaryTransportSatellite,
    localizations.transportThread: localizations.glossaryTransportThread,

    // Wi-Fi bands and standards
    localizations.wifiBand24Ghz: localizations.glossaryBand24Ghz,
    localizations.wifiBand5Ghz: localizations.glossaryBand5Ghz,
    localizations.wifiBand6Ghz: localizations.glossaryBand6Ghz,
    localizations.wifiBand60Ghz: localizations.glossaryBand60Ghz,
    localizations.wifiStandardLegacy: localizations.glossaryStandardLegacy,
    localizations.wifiStandard11n: localizations.glossaryStandard11n,
    localizations.wifiStandard11ac: localizations.glossaryStandard11ac,
    localizations.wifiStandard11ax: localizations.glossaryStandard11ax,
    localizations.wifiStandard11ad: localizations.glossaryStandard11ad,
    localizations.wifiStandard11be: localizations.glossaryStandard11be,

    // Wi-Fi security
    localizations.wifiSecurityOpen: localizations.glossarySecurityOpen,
    localizations.wifiSecurityWep: localizations.glossarySecurityWep,
    localizations.wifiSecurityPsk: localizations.glossarySecurityPsk,
    localizations.wifiSecurityEap: localizations.glossarySecurityEap,
    localizations.wifiSecuritySae: localizations.glossarySecuritySae,
    localizations.wifiSecurityOwe: localizations.glossarySecurityOwe,
    localizations.wifiSecurityOsen: localizations.glossarySecurityOsen,
    localizations.wifiSecurityWapiPsk: localizations.glossarySecurityWapiPsk,
    localizations.wifiSecurityWapiCert: localizations.glossarySecurityWapiCert,
    localizations.wifiSecurityEapWpa3Enterprise:
        localizations.glossarySecurityEapWpa3Enterprise,
    localizations.wifiSecurityEapWpa3Enterprise192Bit:
        localizations.glossarySecurityEapWpa3Enterprise192Bit,
    localizations.wifiSecurityPasspointR1R2:
        localizations.glossarySecurityPasspointR1R2,
    localizations.wifiSecurityPasspointR3:
        localizations.glossarySecurityPasspointR3,
    localizations.wifiSecurityDpp: localizations.glossarySecurityDpp,

    // SIM type and states
    localizations.simTypeEsim: localizations.glossarySimTypeEsim,
    localizations.simTypePhysicalSim: localizations.glossarySimTypePhysicalSim,
    localizations.simStateAbsent: localizations.glossarySimStateAbsent,
    localizations.simStatePinRequired:
        localizations.glossarySimStatePinRequired,
    localizations.simStatePukRequired:
        localizations.glossarySimStatePukRequired,
    localizations.simStateNetworkLocked:
        localizations.glossarySimStateNetworkLocked,
    localizations.simStateReady: localizations.glossarySimStateReady,
    localizations.simStateNotReady: localizations.glossarySimStateNotReady,
    localizations.simStatePermDisabled:
        localizations.glossarySimStatePermDisabled,
    localizations.simStateCardIoError:
        localizations.glossarySimStateCardIoError,
    localizations.simStateCardRestricted:
        localizations.glossarySimStateCardRestricted,

    // Mobile data states
    localizations.dataStateDisconnected:
        localizations.glossaryDataStateDisconnected,
    localizations.dataStateConnecting:
        localizations.glossaryDataStateConnecting,
    localizations.dataStateConnected: localizations.glossaryDataStateConnected,
    localizations.dataStateSuspended: localizations.glossaryDataStateSuspended,
    localizations.dataStateDisconnecting:
        localizations.glossaryDataStateDisconnecting,
    localizations.dataStateHandoverInProgress:
        localizations.glossaryDataStateHandover,

    // Cellular network types (stable display strings from the native reader)
    '5G NR': localizations.glossaryNetworkType5gNr,
    'LTE': localizations.glossaryNetworkTypeLte,
    'HSPA+': localizations.glossaryNetworkTypeHspap,
    'HSPA': localizations.glossaryNetworkTypeHspa,
    'HSDPA': localizations.glossaryNetworkTypeHsdpa,
    'HSUPA': localizations.glossaryNetworkTypeHsupa,
    'UMTS': localizations.glossaryNetworkTypeUmts,
    'TD-SCDMA': localizations.glossaryNetworkTypeTdScdma,
    'EVDO B': localizations.glossaryNetworkTypeEvdoB,
    'EVDO A': localizations.glossaryNetworkTypeEvdoA,
    'EVDO 0': localizations.glossaryNetworkTypeEvdo0,
    'eHRPD': localizations.glossaryNetworkTypeEhrpd,
    'IWLAN': localizations.glossaryNetworkTypeIwlan,
    'CDMA': localizations.glossaryNetworkTypeCdma,
    'EDGE': localizations.glossaryNetworkTypeEdge,
    'GPRS': localizations.glossaryNetworkTypeGprs,
    'GSM': localizations.glossaryNetworkTypeGsm,
    'iDEN': localizations.glossaryNetworkTypeIden,
    '1xRTT': localizations.glossaryNetworkType1xRtt,

    // Bluetooth device types and profiles
    localizations.bluetoothDeviceTypeClassic:
        localizations.glossaryDeviceTypeClassic,
    localizations.bluetoothDeviceTypeLowEnergy:
        localizations.glossaryDeviceTypeLowEnergy,
    localizations.bluetoothDeviceTypeDual: localizations.glossaryDeviceTypeDual,
    localizations.bluetoothProfileHeadset: localizations.glossaryProfileHeadset,
    localizations.bluetoothProfileA2dp: localizations.glossaryProfileA2dp,
    localizations.bluetoothProfileHealth: localizations.glossaryProfileHealth,
    localizations.bluetoothProfileGatt: localizations.glossaryProfileGatt,
    localizations.bluetoothProfileGattServer:
        localizations.glossaryProfileGattServer,
    localizations.bluetoothProfileHidDevice:
        localizations.glossaryProfileHidDevice,
    localizations.bluetoothProfileSap: localizations.glossaryProfileSap,

    // GNSS constellations
    localizations.constellationGps: localizations.glossaryConstellationGps,
    localizations.constellationGlonass:
        localizations.glossaryConstellationGlonass,
    localizations.constellationBeidou:
        localizations.glossaryConstellationBeidou,
    localizations.constellationGalileo:
        localizations.glossaryConstellationGalileo,
    localizations.constellationQzss: localizations.glossaryConstellationQzss,
    localizations.constellationSbas: localizations.glossaryConstellationSbas,
    localizations.constellationNavic: localizations.glossaryConstellationNavic,
    localizations.constellationOther: localizations.glossaryConstellationOther,

    // Location provider names
    localizations.gpsProviderLabel: localizations.glossaryGpsProvider,
    localizations.networkProviderLabel: localizations.glossaryNetworkProvider,
    localizations.passiveProviderLabel: localizations.glossaryPassiveProvider,
    localizations.fusedProviderLabel: localizations.glossaryFusedProvider,
  };

  for (final String unknownValue in <String>{
    localizations.simStateUnknown,
    localizations.dataStateUnknown,
    localizations.bluetoothDeviceTypeUnknown,
    localizations.constellationUnknown,
  }) {
    descriptions.putIfAbsent(unknownValue, () => localizations.glossaryUnknown);
  }
  return descriptions[value];
}

/// Shows a dialog with a term and its plain-language explanation.
Future<void> showGlossaryDialog(
  BuildContext context, {
  required String title,
  required String description,
}) {
  final AppLocalizations localizations = AppLocalizations.of(context);
  return showDialog<void>(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        title: Text(title),
        content: SingleChildScrollView(child: Text(description)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(localizations.close),
          ),
        ],
      );
    },
  );
}
