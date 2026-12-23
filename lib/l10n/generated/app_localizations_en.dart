// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Last refreshed: $time';
  }

  @override
  String get loadFailed => 'Could not read device information.';

  @override
  String get notAvailable => 'Not available';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get grantPermission => 'Grant permission';

  @override
  String get openAppSettings => 'Open settings';

  @override
  String get overviewTitle => 'Overview';

  @override
  String get addressesTitle => 'Interfaces, IP & DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Cellular & SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Location & GPS';

  @override
  String get externalIpTitle => 'External IP';

  @override
  String get airplaneModeLabel => 'Airplane mode';

  @override
  String get dataSaverLabel => 'Data saver';

  @override
  String get defaultNetworkLabel => 'Default network';

  @override
  String get defaultDataSubscriptionLabel => 'Default data subscription';

  @override
  String get defaultDataSimLabel => 'Default data SIM';

  @override
  String get noActiveNetwork => 'No active network';

  @override
  String subscriptionIdValue(int id) {
    return 'Subscription $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'SIM slot $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Active network $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Device $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Default network';

  @override
  String get networkInterfacesGroupTitle => 'Network interfaces';

  @override
  String get transportsLabel => 'Transports';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Cellular';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'Low-Power WAN';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satellite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Internet capability';

  @override
  String get validatedCapabilityLabel => 'Validated internet';

  @override
  String get captivePortalLabel => 'Captive portal';

  @override
  String get meteredLabel => 'Metered';

  @override
  String get interfaceNameLabel => 'Interface';

  @override
  String get linkAddressesLabel => 'Local addresses';

  @override
  String get routesLabel => 'Routes';

  @override
  String get dnsServersLabel => 'DNS servers';

  @override
  String get searchDomainsLabel => 'Search domains';

  @override
  String get privateDnsLabel => 'Private DNS active';

  @override
  String get privateDnsHostnameLabel => 'Private DNS hostname';

  @override
  String get httpProxyLabel => 'HTTP proxy';

  @override
  String get interfaceUpLabel => 'Up';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Addresses';

  @override
  String get noInterfaces => 'No interfaces available';

  @override
  String get wifiEnabledLabel => 'Wi-Fi enabled';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Signal strength (dBm)';

  @override
  String get linkSpeedLabel => 'Link speed (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'Receive link speed (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'Transmit link speed (Mbps)';

  @override
  String get frequencyLabel => 'Frequency (MHz)';

  @override
  String get channelLabel => 'Channel';

  @override
  String get bandLabel => 'Band';

  @override
  String get wifiStandardLabel => 'Wi-Fi standard';

  @override
  String get securityTypeLabel => 'Security';

  @override
  String get wifiBand24Ghz => '2.4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 legacy';

  @override
  String get wifiStandard11n => '802.11n (Wi-Fi 4)';

  @override
  String get wifiStandard11ac => '802.11ac (Wi-Fi 5)';

  @override
  String get wifiStandard11ax => '802.11ax (Wi-Fi 6/6E)';

  @override
  String get wifiStandard11ad => '802.11ad (WiGig)';

  @override
  String get wifiStandard11be => '802.11be (Wi-Fi 7)';

  @override
  String get wifiSecurityOpen => 'Open';

  @override
  String get wifiSecurityWep => 'WEP';

  @override
  String get wifiSecurityPsk => 'WPA/WPA2-PSK';

  @override
  String get wifiSecurityEap => 'WPA/WPA2/WPA3-Enterprise (EAP)';

  @override
  String get wifiSecuritySae => 'WPA3-Personal (SAE)';

  @override
  String get wifiSecurityOwe => 'Enhanced Open (OWE)';

  @override
  String get wifiSecurityOsen => 'OSEN';

  @override
  String get wifiSecurityWapiPsk => 'WAPI-PSK';

  @override
  String get wifiSecurityWapiCert => 'WAPI-Cert';

  @override
  String get wifiSecurityEapWpa3Enterprise => 'WPA3-Enterprise';

  @override
  String get wifiSecurityEapWpa3Enterprise192Bit => 'WPA3-Enterprise 192-bit';

  @override
  String get wifiSecurityPasspointR1R2 => 'Passpoint R1/R2';

  @override
  String get wifiSecurityPasspointR3 => 'Passpoint R3';

  @override
  String get wifiSecurityDpp => 'Wi-Fi Easy Connect (DPP)';

  @override
  String get wifiPermissionRationale =>
      'Location permission is required to read Wi-Fi connection details.';

  @override
  String get wifiLocationServicesMessage =>
      'Location services are off; Android may hide the network name.';

  @override
  String get wifiPreciseLocationMessage =>
      'Precise location permission is required for the Wi-Fi network name.';

  @override
  String get cellularDataEnabledLabel => 'Mobile data enabled';

  @override
  String get carrierNameLabel => 'Carrier';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get subscriptionIdLabel => 'Subscription ID';

  @override
  String get simSlotLabel => 'SIM slot';

  @override
  String get simTypeLabel => 'SIM type';

  @override
  String get mobileCountryCodeLabel => 'Mobile country code (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Mobile network code (MNC)';

  @override
  String get countryIsoLabel => 'Country code';

  @override
  String get roamingLabel => 'Roaming';

  @override
  String get simStateLabel => 'SIM state';

  @override
  String get dataNetworkTypeLabel => 'Data network type';

  @override
  String get voiceNetworkTypeLabel => 'Voice network type';

  @override
  String get dataStateLabel => 'Data state';

  @override
  String get signalLevelLabel => 'Signal level';

  @override
  String get signalDbmLabel => 'Signal strength (dBm)';

  @override
  String get noSims => 'No SIM information available';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'Physical SIM';

  @override
  String get simStateAbsent => 'Absent';

  @override
  String get simStatePinRequired => 'PIN required';

  @override
  String get simStatePukRequired => 'PUK required';

  @override
  String get simStateNetworkLocked => 'Network locked';

  @override
  String get simStateReady => 'Ready';

  @override
  String get simStateNotReady => 'Not ready';

  @override
  String get simStatePermDisabled => 'Permanently disabled';

  @override
  String get simStateCardIoError => 'Card I/O error';

  @override
  String get simStateCardRestricted => 'Card restricted';

  @override
  String get simStateUnknown => 'Unknown';

  @override
  String get dataStateDisconnected => 'Disconnected';

  @override
  String get dataStateConnecting => 'Connecting';

  @override
  String get dataStateConnected => 'Connected';

  @override
  String get dataStateSuspended => 'Suspended';

  @override
  String get dataStateDisconnecting => 'Disconnecting';

  @override
  String get dataStateHandoverInProgress => 'Handover in progress';

  @override
  String get dataStateUnknown => 'Unknown';

  @override
  String get phonePermissionRationale =>
      'Phone state permission is required for SIM and cellular details.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth supported';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth enabled';

  @override
  String get bondedDevicesGroupTitle => 'Bonded devices';

  @override
  String get connectedDevicesGroupTitle => 'Connected devices';

  @override
  String get deviceNameLabel => 'Name';

  @override
  String get deviceTypeLabel => 'Type';

  @override
  String get profileLabel => 'Profile';

  @override
  String get noBondedDevices => 'No bonded devices';

  @override
  String get noConnectedDevices => 'No connected devices';

  @override
  String get bluetoothDeviceTypeClassic => 'Classic';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Dual mode';

  @override
  String get bluetoothDeviceTypeUnknown => 'Unknown';

  @override
  String get bluetoothProfileHeadset => 'Headset';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Health';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'GATT Server';

  @override
  String get bluetoothProfileHidDevice => 'HID Device';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'Nearby devices permission is required for Bluetooth details.';

  @override
  String get locationServicesLabel => 'Location services';

  @override
  String get gpsProviderLabel => 'GPS provider';

  @override
  String get networkProviderLabel => 'Network provider';

  @override
  String get passiveProviderLabel => 'Passive provider';

  @override
  String get fusedProviderLabel => 'Fused provider';

  @override
  String get providersLabel => 'Enabled providers';

  @override
  String get locationFixGroupTitle => 'Last known locations';

  @override
  String get providerLabel => 'Provider';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get accuracyLabel => 'Accuracy (m)';

  @override
  String get altitudeLabel => 'Altitude (m)';

  @override
  String get speedLabel => 'Speed (m/s)';

  @override
  String get bearingLabel => 'Bearing (°)';

  @override
  String get fixTimeLabel => 'Fix time';

  @override
  String get noLocationFixes => 'No location fix available';

  @override
  String get gnssGroupTitle => 'GNSS / satellites';

  @override
  String get satellitesVisibleLabel => 'Satellites in view';

  @override
  String get satellitesUsedLabel => 'Used in fix';

  @override
  String get constellationsLabel => 'Constellations';

  @override
  String get constellationGps => 'GPS';

  @override
  String get constellationGlonass => 'GLONASS';

  @override
  String get constellationBeidou => 'BeiDou';

  @override
  String get constellationGalileo => 'Galileo';

  @override
  String get constellationQzss => 'QZSS';

  @override
  String get constellationSbas => 'SBAS';

  @override
  String get constellationNavic => 'NavIC';

  @override
  String get constellationUnknown => 'Unknown';

  @override
  String get constellationOther => 'Other';

  @override
  String get locationPermissionRationale =>
      'Location permission is required for device location details.';

  @override
  String get preciseLocationRationale =>
      'Precise location permission is required for GNSS satellite details.';

  @override
  String get externalIpDescription =>
      'The external IP is not read automatically. Press the button to query ipify.org for the public IPv4 and IPv6 addresses. ipify.org will see your IP address.';

  @override
  String get externalIpProviderNote =>
      'Service: ipify.org (HTTPS, opt-in only)';

  @override
  String get checkExternalIpButton => 'Check external IP';

  @override
  String get checkingExternalIp => 'Checking external IP…';

  @override
  String get ipv4AddressLabel => 'IPv4 address';

  @override
  String get ipv6AddressLabel => 'IPv6 address';

  @override
  String get externalIpNotChecked => 'Not checked yet';

  @override
  String get externalIpLookupFailed => 'Request failed';

  @override
  String get externalIpNoIpv6 =>
      'Unavailable — no IPv6 connection or request failed';
}
