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
  String get refreshAction => 'Refresh';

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
  String get androidVersionLabel => 'Android version';

  @override
  String get apiLevelLabel => 'API level';

  @override
  String get securityPatchLabel => 'Security patch';

  @override
  String get deviceFeaturesGroupTitle => 'Device features';

  @override
  String get wifiHardwareLabel => 'Wi-Fi hardware';

  @override
  String get telephonyHardwareLabel => 'Cellular hardware';

  @override
  String get bluetoothHardwareLabel => 'Bluetooth hardware';

  @override
  String get gpsHardwareLabel => 'GPS hardware';

  @override
  String get esimCapableLabel => 'eSIM capable';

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
  String networkInterfacesGroupTitleCount(int count) {
    return 'Network interfaces ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Down network interfaces ($count)';
  }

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
  String get downstreamBandwidthLabel => 'Downstream bandwidth (kbps)';

  @override
  String get upstreamBandwidthLabel => 'Upstream bandwidth (kbps)';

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
  String get signalStrengthsGroupTitle => 'Signal strengths';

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
  String bondedDevicesGroupTitleCount(int count) {
    return 'Bonded devices ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Connected devices';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Connected devices ($count)';
  }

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
  String locationFixGroupTitleCount(int count) {
    return 'Last known locations ($count)';
  }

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
  String get mockLocationLabel => 'Mock location';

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
  String get averageCn0Label => 'Average signal (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label =>
      'Constellation signal (C/N0 dB-Hz)';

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

  @override
  String get appearanceTitle => 'Appearance';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageDirectionNote =>
      'Hebrew and Arabic switch the layout to right-to-left. Interface text stays English until translations are added.';

  @override
  String versionValue(String version) {
    return 'Version $version';
  }

  @override
  String get close => 'Close';

  @override
  String get glossaryAirplaneMode =>
      'Airplane mode turns off Wi-Fi, cellular, and Bluetooth radios so the phone cannot connect to networks until it is turned off.';

  @override
  String get glossaryDataSaver =>
      'Android\'s Data Saver limits background mobile-data use for apps unless they are allowed unrestricted access.';

  @override
  String get glossaryDefaultNetwork =>
      'The network Android currently prefers for internet traffic, such as Wi-Fi or mobile data. The value lists its transport types.';

  @override
  String get glossaryDefaultDataSubscription =>
      'The subscription ID Android uses for mobile data by default, usually the selected SIM or eSIM.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifies the SIM or eSIM Android uses for mobile data by default. In Overview it shows that SIM name; here it shows whether this subscription is the default.';

  @override
  String get glossaryTransports =>
      'The kinds of network links this network uses, such as Wi-Fi, cellular, Ethernet, VPN, or Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Whether Android believes this network can reach the internet.';

  @override
  String get glossaryValidatedInternet =>
      'Whether Android successfully verified that this network actually has working internet access.';

  @override
  String get glossaryCaptivePortal =>
      'Whether this network is behind a captive portal, such as a hotel or cafe login page.';

  @override
  String get glossaryMetered =>
      'Whether this network is treated as metered, meaning data use may count against a limit or cost extra.';

  @override
  String get glossaryInterfaceName =>
      'The system network interface used for this connection, such as wlan0 for Wi-Fi or rmnet0 for cellular.';

  @override
  String get glossaryLocalAddresses =>
      'The IP addresses and prefix lengths assigned to this device on the network, using CIDR notation such as 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Routing table entries for this network. Each line shows a destination, the gateway packets go through (shown with an arrow), and the outgoing interface in brackets.';

  @override
  String get glossaryDnsServers =>
      'The Domain Name System servers used to turn host names into IP addresses.';

  @override
  String get glossarySearchDomains =>
      'Domain suffixes Android appends when you use a short host name on this network.';

  @override
  String get glossaryPrivateDnsActive =>
      'Whether Android\'s Private DNS (DNS over TLS) is active for this network.';

  @override
  String get glossaryPrivateDnsHostname =>
      'The host name of the Private DNS server, if Android is using one.';

  @override
  String get glossaryHttpProxy =>
      'The HTTP proxy Android uses for this network, if any. A direct connection shows Not available.';

  @override
  String get glossaryInterfaceUp =>
      'Whether the network interface is up and able to pass traffic.';

  @override
  String get glossaryMtu =>
      'Maximum Transmission Unit: the largest IP packet size the interface can send without fragmentation, in bytes.';

  @override
  String get glossaryInterfaceAddresses =>
      'The IP addresses currently assigned to this network interface.';

  @override
  String get glossaryWifiEnabled => 'Whether the Wi-Fi radio is turned on.';

  @override
  String get glossarySsid =>
      'SSID is the name of the Wi-Fi network. Android may hide it without location permission or when location services are off.';

  @override
  String get glossaryWifiSignalStrength =>
      'Signal strength in dBm (decibels relative to one milliwatt). Values closer to 0 are stronger, for example -40 dBm is stronger than -80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'The current Wi-Fi link speed between the phone and the access point, in megabits per second.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'The current receive (download) link speed for Wi-Fi, in megabits per second.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'The current transmit (upload) link speed for Wi-Fi, in megabits per second.';

  @override
  String get glossaryFrequency =>
      'The center frequency of the Wi-Fi channel, in megahertz (MHz).';

  @override
  String get glossaryChannel =>
      'The Wi-Fi channel number within its frequency band.';

  @override
  String get glossaryBand =>
      'The Wi-Fi frequency band in use, such as 2.4 GHz, 5 GHz, 6 GHz, or 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'The Wi-Fi generation or IEEE 802.11 standard the connection uses, such as Wi-Fi 5 (802.11ac) or Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'The security protocol used to protect the Wi-Fi connection.';

  @override
  String get glossaryCellularDataEnabled =>
      'Whether mobile data is turned on for the default data subscription.';

  @override
  String get glossaryCarrierName =>
      'The carrier name stored on the SIM or eSIM profile. Some devices may hide it or leave it empty.';

  @override
  String get glossaryDisplayName =>
      'The user-visible name Android assigns to this SIM or eSIM, often the carrier name or a custom label.';

  @override
  String get glossarySubscriptionId =>
      'Android\'s numeric identifier for this SIM or eSIM subscription. It is not a phone number or ICCID.';

  @override
  String get glossarySimSlot =>
      'The logical SIM slot index Android reports for this subscription. It does not necessarily match a physical SIM tray.';

  @override
  String get glossarySimType =>
      'Whether Android reports this subscription as an embedded SIM (eSIM) or a physical SIM. This field requires Android 9 or newer.';

  @override
  String get glossaryMcc =>
      'Mobile Country Code (MCC): a three-digit number identifying the country for this SIM\'s home network.';

  @override
  String get glossaryMnc =>
      'Mobile Network Code (MNC): digits identifying the carrier within the country.';

  @override
  String get glossaryCountryIso =>
      'The ISO country code associated with the SIM or current registration, such as us or gb.';

  @override
  String get glossaryRoaming =>
      'Whether the phone is currently registered on a network outside the SIM\'s home network.';

  @override
  String get glossarySimState =>
      'The current state of the SIM card, such as Ready, PIN required, or Absent.';

  @override
  String get glossaryDataNetworkType =>
      'The mobile network technology currently used for data, such as LTE or 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'The mobile network technology currently used for voice calls, such as LTE or 5G NR.';

  @override
  String get glossaryDataState =>
      'The current mobile-data connection state, such as Connected, Connecting, or Disconnected.';

  @override
  String get glossarySignalLevel =>
      'Android\'s general signal strength level, usually from 0 (none) to 4 (strong).';

  @override
  String get glossaryBluetoothSupported =>
      'Whether this device has Bluetooth hardware and support.';

  @override
  String get glossaryBluetoothEnabled =>
      'Whether the Bluetooth radio is turned on.';

  @override
  String get glossaryDeviceName => 'The name reported by the Bluetooth device.';

  @override
  String get glossaryDeviceType =>
      'The kind of Bluetooth radio: Classic (BR/EDR), Low Energy (BLE), or Dual mode (both).';

  @override
  String get glossaryProfile =>
      'The Bluetooth profile used by this connected device, which describes the kind of service it provides.';

  @override
  String get glossaryLocationServices =>
      'Whether Android\'s system Location switch is turned on.';

  @override
  String get glossaryGpsProvider =>
      'The GPS location provider uses satellite signals for precise position.';

  @override
  String get glossaryNetworkProvider =>
      'The network location provider is enabled. It estimates position from Wi-Fi and cellular signals.';

  @override
  String get glossaryPassiveProvider =>
      'The passive location provider receives location updates from other apps without requesting its own.';

  @override
  String get glossaryEnabledProviders =>
      'The location providers Android currently allows to supply location information.';

  @override
  String get glossaryProvider =>
      'The location provider that produced this fix, such as GPS, network, passive, or fused.';

  @override
  String get glossaryLatitude =>
      'Latitude in decimal degrees. Positive values are north of the equator; negative values are south.';

  @override
  String get glossaryLongitude =>
      'Longitude in decimal degrees. Positive values are east of the prime meridian; negative values are west.';

  @override
  String get glossaryAccuracy =>
      'Estimated horizontal accuracy radius in meters. Smaller values are more precise.';

  @override
  String get glossaryAltitude =>
      'Altitude above the reference ellipsoid in meters.';

  @override
  String get glossarySpeed => 'Ground speed in meters per second.';

  @override
  String get glossaryBearing =>
      'Direction of movement in degrees clockwise from north, from 0 to 360.';

  @override
  String get glossaryFixTime => 'The time when the location fix was recorded.';

  @override
  String get glossarySatellitesVisible =>
      'The number of GNSS satellites currently visible to the receiver.';

  @override
  String get glossarySatellitesUsed =>
      'The number of visible GNSS satellites used to calculate the latest fix.';

  @override
  String get glossaryConstellations =>
      'The satellite navigation systems contributing to GNSS, such as GPS, GLONASS, BeiDou, and Galileo, with satellite counts.';

  @override
  String get glossaryIpv4Address =>
      'The public IPv4 address returned by ipify.org for this device\'s internet connection, if available.';

  @override
  String get glossaryIpv6Address =>
      'The public IPv6 address returned by ipify.org, if the connection supports IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi is a wireless local network technology used for internet and local connections.';

  @override
  String get glossaryTransportCellular =>
      'Cellular uses a mobile carrier\'s radio network for calls and mobile data.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet is a wired network connection, often through USB-C or a dock on phones.';

  @override
  String get glossaryTransportVpn =>
      'VPN stands for Virtual Private Network. Android routes traffic through a secure tunnel, and apps see the VPN as the active network.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth is a short-range wireless technology. Android can use it for network access through Bluetooth tethering or a personal area network.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware lets nearby devices communicate directly without an access point.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) is a low-power wireless transport used for small IoT networks.';

  @override
  String get glossaryTransportUsb =>
      'USB networking carries network traffic over a USB cable or adapter.';

  @override
  String get glossaryTransportSatellite =>
      'Satellite networking uses a satellite link for connectivity, often in remote areas.';

  @override
  String get glossaryTransportThread =>
      'Thread is a low-power mesh networking protocol for smart-home devices. Android can use it as an IPv6 transport.';

  @override
  String get glossaryBand24Ghz =>
      'The 2.4 GHz band reaches farther and passes through walls better, but it is slower and more crowded.';

  @override
  String get glossaryBand5Ghz =>
      'The 5 GHz band is faster than 2.4 GHz with less interference, but has a shorter range.';

  @override
  String get glossaryBand6Ghz =>
      'The 6 GHz band is used by Wi-Fi 6E and Wi-Fi 7. It offers more spectrum and less congestion, with shorter range.';

  @override
  String get glossaryBand60Ghz =>
      'The 60 GHz band (WiGig) offers very high speeds over very short distances.';

  @override
  String get glossaryStandardLegacy =>
      'Older 802.11 standards before Wi-Fi 4. They are slow and now obsolete.';

  @override
  String get glossaryStandard11n =>
      '802.11n is Wi-Fi 4. It introduced MIMO and works on 2.4 GHz and 5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac is Wi-Fi 5. It brought faster speeds, mainly on the 5 GHz band.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax is Wi-Fi 6 or Wi-Fi 6E. It improves efficiency in crowded networks; 6E adds the 6 GHz band.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad is WiGig on 60 GHz. It is very fast over very short distances.';

  @override
  String get glossaryStandard11be =>
      '802.11be is Wi-Fi 7. It offers higher speeds and lower latency using 2.4, 5, and 6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'An open Wi-Fi network has no encryption or password, so nearby devices can potentially observe traffic.';

  @override
  String get glossarySecurityWep =>
      'WEP is an obsolete and insecure Wi-Fi encryption standard that is easily broken.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK uses a shared password. WPA2 is stronger than the original WPA.';

  @override
  String get glossarySecurityEap =>
      'Enterprise Wi-Fi uses EAP (Extensible Authentication Protocol) with a login server or certificate instead of one shared password.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal uses SAE (Simultaneous Authentication of Equals) to protect passwords against offline guessing.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) encrypts traffic on an open Wi-Fi network without requiring a shared password.';

  @override
  String get glossarySecurityOsen =>
      'OSEN is a Hotspot 2.0 security mode for open mobile carrier Wi-Fi networks.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK is a Chinese WLAN security standard that uses a pre-shared key.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert is a Chinese WLAN security standard that uses certificates.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise uses EAP authentication with stronger cryptography for business networks.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192-bit is a WPA3-Enterprise mode with 192-bit cryptographic strength.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) release 1 and 2 allow automatic secure roaming between participating hotspots.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint release 3 adds further security and privacy features for automatic hotspot roaming.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, Device Provisioning Protocol) configures Wi-Fi devices securely with a QR code or NFC.';

  @override
  String get glossarySimTypeEsim =>
      'An eSIM is an embedded, reprogrammable SIM chip built into the device. Carrier profiles are downloaded instead of swapping a card.';

  @override
  String get glossarySimTypePhysicalSim =>
      'A physical SIM is a removable card that stores the carrier subscription.';

  @override
  String get glossarySimStateAbsent => 'No SIM card was detected in that slot.';

  @override
  String get glossarySimStatePinRequired =>
      'The SIM is locked and needs the SIM PIN to unlock.';

  @override
  String get glossarySimStatePukRequired =>
      'The SIM is locked after too many wrong PIN attempts and needs the carrier PUK code.';

  @override
  String get glossarySimStateNetworkLocked =>
      'The SIM is locked to a specific carrier network.';

  @override
  String get glossarySimStateReady => 'The SIM is ready to use.';

  @override
  String get glossarySimStateNotReady =>
      'The SIM is present but not ready yet, for example while it is still initializing.';

  @override
  String get glossarySimStatePermDisabled =>
      'The SIM is permanently disabled by the carrier or system.';

  @override
  String get glossarySimStateCardIoError =>
      'The phone could not communicate with the SIM card.';

  @override
  String get glossarySimStateCardRestricted =>
      'The SIM is restricted by carrier policy.';

  @override
  String get glossaryDataStateDisconnected =>
      'There is no active mobile-data connection.';

  @override
  String get glossaryDataStateConnecting =>
      'The phone is setting up a mobile-data connection.';

  @override
  String get glossaryDataStateConnected =>
      'The mobile-data connection is active.';

  @override
  String get glossaryDataStateSuspended =>
      'The mobile-data connection is temporarily suspended.';

  @override
  String get glossaryDataStateDisconnecting =>
      'The phone is tearing down the mobile-data connection.';

  @override
  String get glossaryDataStateHandover =>
      'The mobile-data connection is moving between network technologies or cells.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) is the fifth-generation cellular standard, offering higher speeds and lower latency than 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) is the 4G cellular standard.';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ is an evolved 3G data technology that is faster than basic HSPA.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) is a 3G mobile-data technology.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) adds faster downloads to 3G UMTS networks.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) adds faster uploads to 3G UMTS networks.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) is a 3G cellular standard.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA is a 3G cellular standard used mainly in China.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized revision B) is a faster 3G CDMA data standard.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized revision A) is a 3G CDMA data standard.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized revision 0) is an early 3G CDMA data standard.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) is a CDMA/EVDO technology that interworks with LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN is Interworking WLAN, used for cellular services such as Wi-Fi calling over a Wi-Fi connection.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) is an older 2G/3G cellular standard.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) is a 2.5G mobile-data technology over GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) is an early 2G mobile-data technology.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) is a 2G cellular standard.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) is an older trunked radio and cellular technology.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT is CDMA2000 1x, a 2.5G/3G CDMA data technology.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Classic (BR/EDR) is used for older audio and data profiles.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) is optimized for low-power devices such as sensors and wearables.';

  @override
  String get glossaryDeviceTypeDual =>
      'A dual-mode Bluetooth device supports both Bluetooth Classic and Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'The Headset profile carries headset audio and microphone signals.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) streams high-quality stereo audio to headphones or speakers.';

  @override
  String get glossaryProfileHealth =>
      'The Health profile is used by Bluetooth medical devices.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) is the data-exchange protocol for Bluetooth Low Energy devices.';

  @override
  String get glossaryProfileGattServer =>
      'The device acts as a GATT server, providing Bluetooth Low Energy data to another device.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) is used by keyboards, mice, game controllers, and similar devices.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) lets a car or another device use the phone SIM for calls.';

  @override
  String get glossaryConstellationGps =>
      'GPS is the United States Global Positioning System.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS is the Russian satellite navigation system.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou is the Chinese satellite navigation system.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo is the European Union satellite navigation system.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS is the Japanese Quasi-Zenith Satellite System, which improves GPS coverage around Japan and the Asia-Pacific.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (Satellite Based Augmentation System) improves satellite positioning accuracy using geostationary satellites.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC is India\'s regional satellite navigation system (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Another satellite navigation constellation that is not listed separately.';

  @override
  String get glossaryUnknown =>
      'Android could not determine this value or does not recognize the reported value.';

  @override
  String get glossaryFusedProvider =>
      'The fused location provider combines GPS, Wi-Fi, cellular, and sensor signals to estimate position efficiently.';

  @override
  String get glossaryAndroidVersion =>
      'The Android release reported by this device. Newer releases expose more data, but permission and vendor rules still vary.';

  @override
  String get glossaryApiLevel =>
      'The numeric Android API level, for example 24 means Android 7.0 and 35 means Android 15.';

  @override
  String get glossarySecurityPatch =>
      'The Android security patch date. An old patch level can explain restricted or changed behavior.';

  @override
  String get glossaryWifiHardware =>
      'Whether this device has Wi-Fi hardware. When No, Wi-Fi rows stay Not available.';

  @override
  String get glossaryTelephonyHardware =>
      'Whether this device has cellular telephony hardware. When No, SIM and mobile-data rows stay Not available.';

  @override
  String get glossaryBluetoothHardware =>
      'Whether this device has Bluetooth hardware.';

  @override
  String get glossaryGpsHardware =>
      'Whether this device has GPS (satellite positioning) hardware.';

  @override
  String get glossaryEsimCapable =>
      'Whether this device has an enabled eSIM chip. Checking this needs Android 9 or newer and never reads the EID or a profile identifier.';

  @override
  String get glossaryDownstreamBandwidth =>
      'Android\'s estimated downstream (download) bandwidth for this network in kilobits per second. It is an estimate, not a speed test.';

  @override
  String get glossaryUpstreamBandwidth =>
      'Android\'s estimated upstream (upload) bandwidth for this network in kilobits per second. It is an estimate, not a speed test.';

  @override
  String get glossaryAverageCn0 =>
      'Average carrier-to-noise density (C/N0) across visible satellites, in dB-Hz. Higher values mean a cleaner satellite signal.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'Average C/N0 for each satellite constellation. Higher values mean a cleaner signal for that system.';

  @override
  String get glossaryMockLocation =>
      'Whether this location came from a mock location app instead of real hardware. Mock locations are useful for testing but are not a real position.';
}
