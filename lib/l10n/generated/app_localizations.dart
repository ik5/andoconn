import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'AndoConn'**
  String get appTitle;

  /// No description provided for @lastRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Last refreshed: {time}'**
  String lastRefreshed(String time);

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read device information.'**
  String get loadFailed;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @grantPermission.
  ///
  /// In en, this message translates to:
  /// **'Grant permission'**
  String get grantPermission;

  /// No description provided for @openAppSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openAppSettings;

  /// No description provided for @overviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overviewTitle;

  /// No description provided for @addressesTitle.
  ///
  /// In en, this message translates to:
  /// **'Interfaces, IP & DNS'**
  String get addressesTitle;

  /// No description provided for @wifiTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifiTitle;

  /// No description provided for @cellularTitle.
  ///
  /// In en, this message translates to:
  /// **'Cellular & SIM'**
  String get cellularTitle;

  /// No description provided for @bluetoothTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get bluetoothTitle;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location & GPS'**
  String get locationTitle;

  /// No description provided for @externalIpTitle.
  ///
  /// In en, this message translates to:
  /// **'External IP'**
  String get externalIpTitle;

  /// No description provided for @airplaneModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Airplane mode'**
  String get airplaneModeLabel;

  /// No description provided for @dataSaverLabel.
  ///
  /// In en, this message translates to:
  /// **'Data saver'**
  String get dataSaverLabel;

  /// No description provided for @defaultNetworkLabel.
  ///
  /// In en, this message translates to:
  /// **'Default network'**
  String get defaultNetworkLabel;

  /// No description provided for @defaultDataSubscriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Default data subscription'**
  String get defaultDataSubscriptionLabel;

  /// No description provided for @defaultDataSimLabel.
  ///
  /// In en, this message translates to:
  /// **'Default data SIM'**
  String get defaultDataSimLabel;

  /// No description provided for @noActiveNetwork.
  ///
  /// In en, this message translates to:
  /// **'No active network'**
  String get noActiveNetwork;

  /// No description provided for @subscriptionIdValue.
  ///
  /// In en, this message translates to:
  /// **'Subscription {id}'**
  String subscriptionIdValue(int id);

  /// No description provided for @simSlotTitle.
  ///
  /// In en, this message translates to:
  /// **'SIM slot {number}'**
  String simSlotTitle(int number);

  /// No description provided for @activeNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Active network {number}'**
  String activeNetworkTitle(int number);

  /// No description provided for @deviceNumberTitle.
  ///
  /// In en, this message translates to:
  /// **'Device {number}'**
  String deviceNumberTitle(int number);

  /// No description provided for @defaultNetworkGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Default network'**
  String get defaultNetworkGroupTitle;

  /// No description provided for @networkInterfacesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Network interfaces'**
  String get networkInterfacesGroupTitle;

  /// No description provided for @transportsLabel.
  ///
  /// In en, this message translates to:
  /// **'Transports'**
  String get transportsLabel;

  /// No description provided for @transportWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get transportWifi;

  /// No description provided for @transportCellular.
  ///
  /// In en, this message translates to:
  /// **'Cellular'**
  String get transportCellular;

  /// No description provided for @transportEthernet.
  ///
  /// In en, this message translates to:
  /// **'Ethernet'**
  String get transportEthernet;

  /// No description provided for @transportVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN'**
  String get transportVpn;

  /// No description provided for @transportBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get transportBluetooth;

  /// No description provided for @transportWifiAware.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Aware'**
  String get transportWifiAware;

  /// No description provided for @transportLowPan.
  ///
  /// In en, this message translates to:
  /// **'Low-Power WAN'**
  String get transportLowPan;

  /// No description provided for @transportUsb.
  ///
  /// In en, this message translates to:
  /// **'USB'**
  String get transportUsb;

  /// No description provided for @transportSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get transportSatellite;

  /// No description provided for @transportThread.
  ///
  /// In en, this message translates to:
  /// **'Thread'**
  String get transportThread;

  /// No description provided for @internetCapabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Internet capability'**
  String get internetCapabilityLabel;

  /// No description provided for @validatedCapabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Validated internet'**
  String get validatedCapabilityLabel;

  /// No description provided for @captivePortalLabel.
  ///
  /// In en, this message translates to:
  /// **'Captive portal'**
  String get captivePortalLabel;

  /// No description provided for @meteredLabel.
  ///
  /// In en, this message translates to:
  /// **'Metered'**
  String get meteredLabel;

  /// No description provided for @interfaceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Interface'**
  String get interfaceNameLabel;

  /// No description provided for @linkAddressesLabel.
  ///
  /// In en, this message translates to:
  /// **'Local addresses'**
  String get linkAddressesLabel;

  /// No description provided for @routesLabel.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get routesLabel;

  /// No description provided for @dnsServersLabel.
  ///
  /// In en, this message translates to:
  /// **'DNS servers'**
  String get dnsServersLabel;

  /// No description provided for @searchDomainsLabel.
  ///
  /// In en, this message translates to:
  /// **'Search domains'**
  String get searchDomainsLabel;

  /// No description provided for @privateDnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Private DNS active'**
  String get privateDnsLabel;

  /// No description provided for @privateDnsHostnameLabel.
  ///
  /// In en, this message translates to:
  /// **'Private DNS hostname'**
  String get privateDnsHostnameLabel;

  /// No description provided for @httpProxyLabel.
  ///
  /// In en, this message translates to:
  /// **'HTTP proxy'**
  String get httpProxyLabel;

  /// No description provided for @interfaceUpLabel.
  ///
  /// In en, this message translates to:
  /// **'Up'**
  String get interfaceUpLabel;

  /// No description provided for @interfaceMtuLabel.
  ///
  /// In en, this message translates to:
  /// **'MTU'**
  String get interfaceMtuLabel;

  /// No description provided for @interfaceAddressesLabel.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get interfaceAddressesLabel;

  /// No description provided for @noInterfaces.
  ///
  /// In en, this message translates to:
  /// **'No interfaces available'**
  String get noInterfaces;

  /// No description provided for @wifiEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi enabled'**
  String get wifiEnabledLabel;

  /// No description provided for @ssidLabel.
  ///
  /// In en, this message translates to:
  /// **'SSID'**
  String get ssidLabel;

  /// No description provided for @signalStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Signal strength (dBm)'**
  String get signalStrengthLabel;

  /// No description provided for @linkSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Link speed (Mbps)'**
  String get linkSpeedLabel;

  /// No description provided for @receiveLinkSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Receive link speed (Mbps)'**
  String get receiveLinkSpeedLabel;

  /// No description provided for @transmitLinkSpeedLabel.
  ///
  /// In en, this message translates to:
  /// **'Transmit link speed (Mbps)'**
  String get transmitLinkSpeedLabel;

  /// No description provided for @frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency (MHz)'**
  String get frequencyLabel;

  /// No description provided for @channelLabel.
  ///
  /// In en, this message translates to:
  /// **'Channel'**
  String get channelLabel;

  /// No description provided for @bandLabel.
  ///
  /// In en, this message translates to:
  /// **'Band'**
  String get bandLabel;

  /// No description provided for @wifiStandardLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi standard'**
  String get wifiStandardLabel;

  /// No description provided for @securityTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityTypeLabel;

  /// No description provided for @wifiBand24Ghz.
  ///
  /// In en, this message translates to:
  /// **'2.4 GHz'**
  String get wifiBand24Ghz;

  /// No description provided for @wifiBand5Ghz.
  ///
  /// In en, this message translates to:
  /// **'5 GHz'**
  String get wifiBand5Ghz;

  /// No description provided for @wifiBand6Ghz.
  ///
  /// In en, this message translates to:
  /// **'6 GHz'**
  String get wifiBand6Ghz;

  /// No description provided for @wifiBand60Ghz.
  ///
  /// In en, this message translates to:
  /// **'60 GHz'**
  String get wifiBand60Ghz;

  /// No description provided for @wifiStandardLegacy.
  ///
  /// In en, this message translates to:
  /// **'802.11 legacy'**
  String get wifiStandardLegacy;

  /// No description provided for @wifiStandard11n.
  ///
  /// In en, this message translates to:
  /// **'802.11n (Wi-Fi 4)'**
  String get wifiStandard11n;

  /// No description provided for @wifiStandard11ac.
  ///
  /// In en, this message translates to:
  /// **'802.11ac (Wi-Fi 5)'**
  String get wifiStandard11ac;

  /// No description provided for @wifiStandard11ax.
  ///
  /// In en, this message translates to:
  /// **'802.11ax (Wi-Fi 6/6E)'**
  String get wifiStandard11ax;

  /// No description provided for @wifiStandard11ad.
  ///
  /// In en, this message translates to:
  /// **'802.11ad (WiGig)'**
  String get wifiStandard11ad;

  /// No description provided for @wifiStandard11be.
  ///
  /// In en, this message translates to:
  /// **'802.11be (Wi-Fi 7)'**
  String get wifiStandard11be;

  /// No description provided for @wifiSecurityOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get wifiSecurityOpen;

  /// No description provided for @wifiSecurityWep.
  ///
  /// In en, this message translates to:
  /// **'WEP'**
  String get wifiSecurityWep;

  /// No description provided for @wifiSecurityPsk.
  ///
  /// In en, this message translates to:
  /// **'WPA/WPA2-PSK'**
  String get wifiSecurityPsk;

  /// No description provided for @wifiSecurityEap.
  ///
  /// In en, this message translates to:
  /// **'WPA/WPA2/WPA3-Enterprise (EAP)'**
  String get wifiSecurityEap;

  /// No description provided for @wifiSecuritySae.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Personal (SAE)'**
  String get wifiSecuritySae;

  /// No description provided for @wifiSecurityOwe.
  ///
  /// In en, this message translates to:
  /// **'Enhanced Open (OWE)'**
  String get wifiSecurityOwe;

  /// No description provided for @wifiSecurityOsen.
  ///
  /// In en, this message translates to:
  /// **'OSEN'**
  String get wifiSecurityOsen;

  /// No description provided for @wifiSecurityWapiPsk.
  ///
  /// In en, this message translates to:
  /// **'WAPI-PSK'**
  String get wifiSecurityWapiPsk;

  /// No description provided for @wifiSecurityWapiCert.
  ///
  /// In en, this message translates to:
  /// **'WAPI-Cert'**
  String get wifiSecurityWapiCert;

  /// No description provided for @wifiSecurityEapWpa3Enterprise.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Enterprise'**
  String get wifiSecurityEapWpa3Enterprise;

  /// No description provided for @wifiSecurityEapWpa3Enterprise192Bit.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Enterprise 192-bit'**
  String get wifiSecurityEapWpa3Enterprise192Bit;

  /// No description provided for @wifiSecurityPasspointR1R2.
  ///
  /// In en, this message translates to:
  /// **'Passpoint R1/R2'**
  String get wifiSecurityPasspointR1R2;

  /// No description provided for @wifiSecurityPasspointR3.
  ///
  /// In en, this message translates to:
  /// **'Passpoint R3'**
  String get wifiSecurityPasspointR3;

  /// No description provided for @wifiSecurityDpp.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Easy Connect (DPP)'**
  String get wifiSecurityDpp;

  /// No description provided for @wifiPermissionRationale.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to read Wi-Fi connection details.'**
  String get wifiPermissionRationale;

  /// No description provided for @wifiLocationServicesMessage.
  ///
  /// In en, this message translates to:
  /// **'Location services are off; Android may hide the network name.'**
  String get wifiLocationServicesMessage;

  /// No description provided for @wifiPreciseLocationMessage.
  ///
  /// In en, this message translates to:
  /// **'Precise location permission is required for the Wi-Fi network name.'**
  String get wifiPreciseLocationMessage;

  /// No description provided for @cellularDataEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile data enabled'**
  String get cellularDataEnabledLabel;

  /// No description provided for @carrierNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get carrierNameLabel;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayNameLabel;

  /// No description provided for @subscriptionIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Subscription ID'**
  String get subscriptionIdLabel;

  /// No description provided for @simSlotLabel.
  ///
  /// In en, this message translates to:
  /// **'SIM slot'**
  String get simSlotLabel;

  /// No description provided for @simTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'SIM type'**
  String get simTypeLabel;

  /// No description provided for @mobileCountryCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile country code (MCC)'**
  String get mobileCountryCodeLabel;

  /// No description provided for @mobileNetworkCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile network code (MNC)'**
  String get mobileNetworkCodeLabel;

  /// No description provided for @countryIsoLabel.
  ///
  /// In en, this message translates to:
  /// **'Country code'**
  String get countryIsoLabel;

  /// No description provided for @roamingLabel.
  ///
  /// In en, this message translates to:
  /// **'Roaming'**
  String get roamingLabel;

  /// No description provided for @simStateLabel.
  ///
  /// In en, this message translates to:
  /// **'SIM state'**
  String get simStateLabel;

  /// No description provided for @dataNetworkTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Data network type'**
  String get dataNetworkTypeLabel;

  /// No description provided for @voiceNetworkTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice network type'**
  String get voiceNetworkTypeLabel;

  /// No description provided for @dataStateLabel.
  ///
  /// In en, this message translates to:
  /// **'Data state'**
  String get dataStateLabel;

  /// No description provided for @signalLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Signal level'**
  String get signalLevelLabel;

  /// No description provided for @signalDbmLabel.
  ///
  /// In en, this message translates to:
  /// **'Signal strength (dBm)'**
  String get signalDbmLabel;

  /// No description provided for @noSims.
  ///
  /// In en, this message translates to:
  /// **'No SIM information available'**
  String get noSims;

  /// No description provided for @simTypeEsim.
  ///
  /// In en, this message translates to:
  /// **'eSIM'**
  String get simTypeEsim;

  /// No description provided for @simTypePhysicalSim.
  ///
  /// In en, this message translates to:
  /// **'Physical SIM'**
  String get simTypePhysicalSim;

  /// No description provided for @simStateAbsent.
  ///
  /// In en, this message translates to:
  /// **'Absent'**
  String get simStateAbsent;

  /// No description provided for @simStatePinRequired.
  ///
  /// In en, this message translates to:
  /// **'PIN required'**
  String get simStatePinRequired;

  /// No description provided for @simStatePukRequired.
  ///
  /// In en, this message translates to:
  /// **'PUK required'**
  String get simStatePukRequired;

  /// No description provided for @simStateNetworkLocked.
  ///
  /// In en, this message translates to:
  /// **'Network locked'**
  String get simStateNetworkLocked;

  /// No description provided for @simStateReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get simStateReady;

  /// No description provided for @simStateNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready'**
  String get simStateNotReady;

  /// No description provided for @simStatePermDisabled.
  ///
  /// In en, this message translates to:
  /// **'Permanently disabled'**
  String get simStatePermDisabled;

  /// No description provided for @simStateCardIoError.
  ///
  /// In en, this message translates to:
  /// **'Card I/O error'**
  String get simStateCardIoError;

  /// No description provided for @simStateCardRestricted.
  ///
  /// In en, this message translates to:
  /// **'Card restricted'**
  String get simStateCardRestricted;

  /// No description provided for @simStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get simStateUnknown;

  /// No description provided for @dataStateDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected'**
  String get dataStateDisconnected;

  /// No description provided for @dataStateConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get dataStateConnecting;

  /// No description provided for @dataStateConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get dataStateConnected;

  /// No description provided for @dataStateSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get dataStateSuspended;

  /// No description provided for @dataStateDisconnecting.
  ///
  /// In en, this message translates to:
  /// **'Disconnecting'**
  String get dataStateDisconnecting;

  /// No description provided for @dataStateHandoverInProgress.
  ///
  /// In en, this message translates to:
  /// **'Handover in progress'**
  String get dataStateHandoverInProgress;

  /// No description provided for @dataStateUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get dataStateUnknown;

  /// No description provided for @phonePermissionRationale.
  ///
  /// In en, this message translates to:
  /// **'Phone state permission is required for SIM and cellular details.'**
  String get phonePermissionRationale;

  /// No description provided for @bluetoothSupportedLabel.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth supported'**
  String get bluetoothSupportedLabel;

  /// No description provided for @bluetoothEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth enabled'**
  String get bluetoothEnabledLabel;

  /// No description provided for @bondedDevicesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Bonded devices'**
  String get bondedDevicesGroupTitle;

  /// No description provided for @connectedDevicesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected devices'**
  String get connectedDevicesGroupTitle;

  /// No description provided for @deviceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get deviceNameLabel;

  /// No description provided for @deviceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get deviceTypeLabel;

  /// No description provided for @profileLabel.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileLabel;

  /// No description provided for @noBondedDevices.
  ///
  /// In en, this message translates to:
  /// **'No bonded devices'**
  String get noBondedDevices;

  /// No description provided for @noConnectedDevices.
  ///
  /// In en, this message translates to:
  /// **'No connected devices'**
  String get noConnectedDevices;

  /// No description provided for @bluetoothDeviceTypeClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get bluetoothDeviceTypeClassic;

  /// No description provided for @bluetoothDeviceTypeLowEnergy.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth LE'**
  String get bluetoothDeviceTypeLowEnergy;

  /// No description provided for @bluetoothDeviceTypeDual.
  ///
  /// In en, this message translates to:
  /// **'Dual mode'**
  String get bluetoothDeviceTypeDual;

  /// No description provided for @bluetoothDeviceTypeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get bluetoothDeviceTypeUnknown;

  /// No description provided for @bluetoothProfileHeadset.
  ///
  /// In en, this message translates to:
  /// **'Headset'**
  String get bluetoothProfileHeadset;

  /// No description provided for @bluetoothProfileA2dp.
  ///
  /// In en, this message translates to:
  /// **'A2DP'**
  String get bluetoothProfileA2dp;

  /// No description provided for @bluetoothProfileHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get bluetoothProfileHealth;

  /// No description provided for @bluetoothProfileGatt.
  ///
  /// In en, this message translates to:
  /// **'GATT'**
  String get bluetoothProfileGatt;

  /// No description provided for @bluetoothProfileGattServer.
  ///
  /// In en, this message translates to:
  /// **'GATT Server'**
  String get bluetoothProfileGattServer;

  /// No description provided for @bluetoothProfileHidDevice.
  ///
  /// In en, this message translates to:
  /// **'HID Device'**
  String get bluetoothProfileHidDevice;

  /// No description provided for @bluetoothProfileSap.
  ///
  /// In en, this message translates to:
  /// **'SAP'**
  String get bluetoothProfileSap;

  /// No description provided for @bluetoothPermissionRationale.
  ///
  /// In en, this message translates to:
  /// **'Nearby devices permission is required for Bluetooth details.'**
  String get bluetoothPermissionRationale;

  /// No description provided for @locationServicesLabel.
  ///
  /// In en, this message translates to:
  /// **'Location services'**
  String get locationServicesLabel;

  /// No description provided for @gpsProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'GPS provider'**
  String get gpsProviderLabel;

  /// No description provided for @networkProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Network provider'**
  String get networkProviderLabel;

  /// No description provided for @passiveProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Passive provider'**
  String get passiveProviderLabel;

  /// No description provided for @fusedProviderLabel.
  ///
  /// In en, this message translates to:
  /// **'Fused provider'**
  String get fusedProviderLabel;

  /// No description provided for @providersLabel.
  ///
  /// In en, this message translates to:
  /// **'Enabled providers'**
  String get providersLabel;

  /// No description provided for @locationFixGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Last known locations'**
  String get locationFixGroupTitle;

  /// No description provided for @providerLabel.
  ///
  /// In en, this message translates to:
  /// **'Provider'**
  String get providerLabel;

  /// No description provided for @latitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitudeLabel;

  /// No description provided for @longitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitudeLabel;

  /// No description provided for @accuracyLabel.
  ///
  /// In en, this message translates to:
  /// **'Accuracy (m)'**
  String get accuracyLabel;

  /// No description provided for @altitudeLabel.
  ///
  /// In en, this message translates to:
  /// **'Altitude (m)'**
  String get altitudeLabel;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'Speed (m/s)'**
  String get speedLabel;

  /// No description provided for @bearingLabel.
  ///
  /// In en, this message translates to:
  /// **'Bearing (°)'**
  String get bearingLabel;

  /// No description provided for @fixTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Fix time'**
  String get fixTimeLabel;

  /// No description provided for @noLocationFixes.
  ///
  /// In en, this message translates to:
  /// **'No location fix available'**
  String get noLocationFixes;

  /// No description provided for @gnssGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'GNSS / satellites'**
  String get gnssGroupTitle;

  /// No description provided for @satellitesVisibleLabel.
  ///
  /// In en, this message translates to:
  /// **'Satellites in view'**
  String get satellitesVisibleLabel;

  /// No description provided for @satellitesUsedLabel.
  ///
  /// In en, this message translates to:
  /// **'Used in fix'**
  String get satellitesUsedLabel;

  /// No description provided for @constellationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Constellations'**
  String get constellationsLabel;

  /// No description provided for @constellationGps.
  ///
  /// In en, this message translates to:
  /// **'GPS'**
  String get constellationGps;

  /// No description provided for @constellationGlonass.
  ///
  /// In en, this message translates to:
  /// **'GLONASS'**
  String get constellationGlonass;

  /// No description provided for @constellationBeidou.
  ///
  /// In en, this message translates to:
  /// **'BeiDou'**
  String get constellationBeidou;

  /// No description provided for @constellationGalileo.
  ///
  /// In en, this message translates to:
  /// **'Galileo'**
  String get constellationGalileo;

  /// No description provided for @constellationQzss.
  ///
  /// In en, this message translates to:
  /// **'QZSS'**
  String get constellationQzss;

  /// No description provided for @constellationSbas.
  ///
  /// In en, this message translates to:
  /// **'SBAS'**
  String get constellationSbas;

  /// No description provided for @constellationNavic.
  ///
  /// In en, this message translates to:
  /// **'NavIC'**
  String get constellationNavic;

  /// No description provided for @constellationUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get constellationUnknown;

  /// No description provided for @constellationOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get constellationOther;

  /// No description provided for @locationPermissionRationale.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required for device location details.'**
  String get locationPermissionRationale;

  /// No description provided for @preciseLocationRationale.
  ///
  /// In en, this message translates to:
  /// **'Precise location permission is required for GNSS satellite details.'**
  String get preciseLocationRationale;

  /// No description provided for @externalIpDescription.
  ///
  /// In en, this message translates to:
  /// **'The external IP is not read automatically. Press the button to query ipify.org for the public IPv4 and IPv6 addresses. ipify.org will see your IP address.'**
  String get externalIpDescription;

  /// No description provided for @externalIpProviderNote.
  ///
  /// In en, this message translates to:
  /// **'Service: ipify.org (HTTPS, opt-in only)'**
  String get externalIpProviderNote;

  /// No description provided for @checkExternalIpButton.
  ///
  /// In en, this message translates to:
  /// **'Check external IP'**
  String get checkExternalIpButton;

  /// No description provided for @checkingExternalIp.
  ///
  /// In en, this message translates to:
  /// **'Checking external IP…'**
  String get checkingExternalIp;

  /// No description provided for @ipv4AddressLabel.
  ///
  /// In en, this message translates to:
  /// **'IPv4 address'**
  String get ipv4AddressLabel;

  /// No description provided for @ipv6AddressLabel.
  ///
  /// In en, this message translates to:
  /// **'IPv6 address'**
  String get ipv6AddressLabel;

  /// No description provided for @externalIpNotChecked.
  ///
  /// In en, this message translates to:
  /// **'Not checked yet'**
  String get externalIpNotChecked;

  /// No description provided for @externalIpLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Request failed'**
  String get externalIpLookupFailed;

  /// No description provided for @externalIpNoIpv6.
  ///
  /// In en, this message translates to:
  /// **'Unavailable — no IPv6 connection or request failed'**
  String get externalIpNoIpv6;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
