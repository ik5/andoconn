import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_he.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uk.dart';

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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('he'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('uk'),
  ];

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

  /// No description provided for @refreshAction.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshAction;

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

  /// No description provided for @androidVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Android version'**
  String get androidVersionLabel;

  /// No description provided for @apiLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'API level'**
  String get apiLevelLabel;

  /// No description provided for @securityPatchLabel.
  ///
  /// In en, this message translates to:
  /// **'Security patch'**
  String get securityPatchLabel;

  /// No description provided for @deviceFeaturesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Device features'**
  String get deviceFeaturesGroupTitle;

  /// No description provided for @wifiHardwareLabel.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi hardware'**
  String get wifiHardwareLabel;

  /// No description provided for @telephonyHardwareLabel.
  ///
  /// In en, this message translates to:
  /// **'Cellular hardware'**
  String get telephonyHardwareLabel;

  /// No description provided for @bluetoothHardwareLabel.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth hardware'**
  String get bluetoothHardwareLabel;

  /// No description provided for @gpsHardwareLabel.
  ///
  /// In en, this message translates to:
  /// **'GPS hardware'**
  String get gpsHardwareLabel;

  /// No description provided for @esimCapableLabel.
  ///
  /// In en, this message translates to:
  /// **'eSIM capable'**
  String get esimCapableLabel;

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

  /// No description provided for @networkInterfacesGroupTitleCount.
  ///
  /// In en, this message translates to:
  /// **'Network interfaces ({count})'**
  String networkInterfacesGroupTitleCount(int count);

  /// No description provided for @downNetworkInterfacesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Down network interfaces ({count})'**
  String downNetworkInterfacesGroupTitle(int count);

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

  /// No description provided for @downstreamBandwidthLabel.
  ///
  /// In en, this message translates to:
  /// **'Downstream bandwidth (kbps)'**
  String get downstreamBandwidthLabel;

  /// No description provided for @upstreamBandwidthLabel.
  ///
  /// In en, this message translates to:
  /// **'Upstream bandwidth (kbps)'**
  String get upstreamBandwidthLabel;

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

  /// No description provided for @signalStrengthsGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Signal strengths'**
  String get signalStrengthsGroupTitle;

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

  /// No description provided for @bondedDevicesGroupTitleCount.
  ///
  /// In en, this message translates to:
  /// **'Bonded devices ({count})'**
  String bondedDevicesGroupTitleCount(int count);

  /// No description provided for @connectedDevicesGroupTitle.
  ///
  /// In en, this message translates to:
  /// **'Connected devices'**
  String get connectedDevicesGroupTitle;

  /// No description provided for @connectedDevicesGroupTitleCount.
  ///
  /// In en, this message translates to:
  /// **'Connected devices ({count})'**
  String connectedDevicesGroupTitleCount(int count);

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

  /// No description provided for @locationFixGroupTitleCount.
  ///
  /// In en, this message translates to:
  /// **'Last known locations ({count})'**
  String locationFixGroupTitleCount(int count);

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

  /// No description provided for @mockLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Mock location'**
  String get mockLocationLabel;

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

  /// No description provided for @averageCn0Label.
  ///
  /// In en, this message translates to:
  /// **'Average signal (C/N0 dB-Hz)'**
  String get averageCn0Label;

  /// No description provided for @constellationAverageCn0Label.
  ///
  /// In en, this message translates to:
  /// **'Constellation signal (C/N0 dB-Hz)'**
  String get constellationAverageCn0Label;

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

  /// No description provided for @appearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceTitle;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageDirectionNote.
  ///
  /// In en, this message translates to:
  /// **'Right-to-left languages switch the layout direction.'**
  String get languageDirectionNote;

  /// No description provided for @versionValue.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionValue(String version);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @glossaryAirplaneMode.
  ///
  /// In en, this message translates to:
  /// **'Airplane mode turns off Wi-Fi, cellular, and Bluetooth radios so the phone cannot connect to networks until it is turned off.'**
  String get glossaryAirplaneMode;

  /// No description provided for @glossaryDataSaver.
  ///
  /// In en, this message translates to:
  /// **'Android\'s Data Saver limits background mobile-data use for apps unless they are allowed unrestricted access.'**
  String get glossaryDataSaver;

  /// No description provided for @glossaryDefaultNetwork.
  ///
  /// In en, this message translates to:
  /// **'The network Android currently prefers for internet traffic, such as Wi-Fi or mobile data. The value lists its transport types.'**
  String get glossaryDefaultNetwork;

  /// No description provided for @glossaryDefaultDataSubscription.
  ///
  /// In en, this message translates to:
  /// **'The subscription ID Android uses for mobile data by default, usually the selected SIM or eSIM.'**
  String get glossaryDefaultDataSubscription;

  /// No description provided for @glossaryDefaultDataSim.
  ///
  /// In en, this message translates to:
  /// **'Identifies the SIM or eSIM Android uses for mobile data by default. In Overview it shows that SIM name; here it shows whether this subscription is the default.'**
  String get glossaryDefaultDataSim;

  /// No description provided for @glossaryTransports.
  ///
  /// In en, this message translates to:
  /// **'The kinds of network links this network uses, such as Wi-Fi, cellular, Ethernet, VPN, or Bluetooth.'**
  String get glossaryTransports;

  /// No description provided for @glossaryInternetCapability.
  ///
  /// In en, this message translates to:
  /// **'Whether Android believes this network can reach the internet.'**
  String get glossaryInternetCapability;

  /// No description provided for @glossaryValidatedInternet.
  ///
  /// In en, this message translates to:
  /// **'Whether Android successfully verified that this network actually has working internet access.'**
  String get glossaryValidatedInternet;

  /// No description provided for @glossaryCaptivePortal.
  ///
  /// In en, this message translates to:
  /// **'Whether this network is behind a captive portal, such as a hotel or cafe login page.'**
  String get glossaryCaptivePortal;

  /// No description provided for @glossaryMetered.
  ///
  /// In en, this message translates to:
  /// **'Whether this network is treated as metered, meaning data use may count against a limit or cost extra.'**
  String get glossaryMetered;

  /// No description provided for @glossaryInterfaceName.
  ///
  /// In en, this message translates to:
  /// **'The system network interface used for this connection, such as wlan0 for Wi-Fi or rmnet0 for cellular.'**
  String get glossaryInterfaceName;

  /// No description provided for @glossaryLocalAddresses.
  ///
  /// In en, this message translates to:
  /// **'The IP addresses and prefix lengths assigned to this device on the network, using CIDR notation such as 192.168.1.23/24.'**
  String get glossaryLocalAddresses;

  /// No description provided for @glossaryRoutes.
  ///
  /// In en, this message translates to:
  /// **'Routing table entries for this network. Each line shows a destination, the gateway packets go through (shown with an arrow), and the outgoing interface in brackets.'**
  String get glossaryRoutes;

  /// No description provided for @glossaryDnsServers.
  ///
  /// In en, this message translates to:
  /// **'The Domain Name System servers used to turn host names into IP addresses.'**
  String get glossaryDnsServers;

  /// No description provided for @glossarySearchDomains.
  ///
  /// In en, this message translates to:
  /// **'Domain suffixes Android appends when you use a short host name on this network.'**
  String get glossarySearchDomains;

  /// No description provided for @glossaryPrivateDnsActive.
  ///
  /// In en, this message translates to:
  /// **'Whether Android\'s Private DNS (DNS over TLS) is active for this network.'**
  String get glossaryPrivateDnsActive;

  /// No description provided for @glossaryPrivateDnsHostname.
  ///
  /// In en, this message translates to:
  /// **'The host name of the Private DNS server, if Android is using one.'**
  String get glossaryPrivateDnsHostname;

  /// No description provided for @glossaryHttpProxy.
  ///
  /// In en, this message translates to:
  /// **'The HTTP proxy Android uses for this network, if any. A direct connection shows Not available.'**
  String get glossaryHttpProxy;

  /// No description provided for @glossaryInterfaceUp.
  ///
  /// In en, this message translates to:
  /// **'Whether the network interface is up and able to pass traffic.'**
  String get glossaryInterfaceUp;

  /// No description provided for @glossaryMtu.
  ///
  /// In en, this message translates to:
  /// **'Maximum Transmission Unit: the largest IP packet size the interface can send without fragmentation, in bytes.'**
  String get glossaryMtu;

  /// No description provided for @glossaryInterfaceAddresses.
  ///
  /// In en, this message translates to:
  /// **'The IP addresses currently assigned to this network interface.'**
  String get glossaryInterfaceAddresses;

  /// No description provided for @glossaryWifiEnabled.
  ///
  /// In en, this message translates to:
  /// **'Whether the Wi-Fi radio is turned on.'**
  String get glossaryWifiEnabled;

  /// No description provided for @glossarySsid.
  ///
  /// In en, this message translates to:
  /// **'SSID is the name of the Wi-Fi network. Android may hide it without location permission or when location services are off.'**
  String get glossarySsid;

  /// No description provided for @glossaryWifiSignalStrength.
  ///
  /// In en, this message translates to:
  /// **'Signal strength in dBm (decibels relative to one milliwatt). Values closer to 0 are stronger, for example -40 dBm is stronger than -80 dBm.'**
  String get glossaryWifiSignalStrength;

  /// No description provided for @glossaryLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'The current Wi-Fi link speed between the phone and the access point, in megabits per second.'**
  String get glossaryLinkSpeed;

  /// No description provided for @glossaryReceiveLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'The current receive (download) link speed for Wi-Fi, in megabits per second.'**
  String get glossaryReceiveLinkSpeed;

  /// No description provided for @glossaryTransmitLinkSpeed.
  ///
  /// In en, this message translates to:
  /// **'The current transmit (upload) link speed for Wi-Fi, in megabits per second.'**
  String get glossaryTransmitLinkSpeed;

  /// No description provided for @glossaryFrequency.
  ///
  /// In en, this message translates to:
  /// **'The center frequency of the Wi-Fi channel, in megahertz (MHz).'**
  String get glossaryFrequency;

  /// No description provided for @glossaryChannel.
  ///
  /// In en, this message translates to:
  /// **'The Wi-Fi channel number within its frequency band.'**
  String get glossaryChannel;

  /// No description provided for @glossaryBand.
  ///
  /// In en, this message translates to:
  /// **'The Wi-Fi frequency band in use, such as 2.4 GHz, 5 GHz, 6 GHz, or 60 GHz.'**
  String get glossaryBand;

  /// No description provided for @glossaryWifiStandard.
  ///
  /// In en, this message translates to:
  /// **'The Wi-Fi generation or IEEE 802.11 standard the connection uses, such as Wi-Fi 5 (802.11ac) or Wi-Fi 6 (802.11ax).'**
  String get glossaryWifiStandard;

  /// No description provided for @glossaryWifiSecurity.
  ///
  /// In en, this message translates to:
  /// **'The security protocol used to protect the Wi-Fi connection.'**
  String get glossaryWifiSecurity;

  /// No description provided for @glossaryCellularDataEnabled.
  ///
  /// In en, this message translates to:
  /// **'Whether mobile data is turned on for the default data subscription.'**
  String get glossaryCellularDataEnabled;

  /// No description provided for @glossaryCarrierName.
  ///
  /// In en, this message translates to:
  /// **'The carrier name stored on the SIM or eSIM profile. Some devices may hide it or leave it empty.'**
  String get glossaryCarrierName;

  /// No description provided for @glossaryDisplayName.
  ///
  /// In en, this message translates to:
  /// **'The user-visible name Android assigns to this SIM or eSIM, often the carrier name or a custom label.'**
  String get glossaryDisplayName;

  /// No description provided for @glossarySubscriptionId.
  ///
  /// In en, this message translates to:
  /// **'Android\'s numeric identifier for this SIM or eSIM subscription. It is not a phone number or ICCID.'**
  String get glossarySubscriptionId;

  /// No description provided for @glossarySimSlot.
  ///
  /// In en, this message translates to:
  /// **'The logical SIM slot index Android reports for this subscription. It does not necessarily match a physical SIM tray.'**
  String get glossarySimSlot;

  /// No description provided for @glossarySimType.
  ///
  /// In en, this message translates to:
  /// **'Whether Android reports this subscription as an embedded SIM (eSIM) or a physical SIM. This field requires Android 9 or newer.'**
  String get glossarySimType;

  /// No description provided for @glossaryMcc.
  ///
  /// In en, this message translates to:
  /// **'Mobile Country Code (MCC): a three-digit number identifying the country for this SIM\'s home network.'**
  String get glossaryMcc;

  /// No description provided for @glossaryMnc.
  ///
  /// In en, this message translates to:
  /// **'Mobile Network Code (MNC): digits identifying the carrier within the country.'**
  String get glossaryMnc;

  /// No description provided for @glossaryCountryIso.
  ///
  /// In en, this message translates to:
  /// **'The ISO country code associated with the SIM or current registration, such as us or gb.'**
  String get glossaryCountryIso;

  /// No description provided for @glossaryRoaming.
  ///
  /// In en, this message translates to:
  /// **'Whether the phone is currently registered on a network outside the SIM\'s home network.'**
  String get glossaryRoaming;

  /// No description provided for @glossarySimState.
  ///
  /// In en, this message translates to:
  /// **'The current state of the SIM card, such as Ready, PIN required, or Absent.'**
  String get glossarySimState;

  /// No description provided for @glossaryDataNetworkType.
  ///
  /// In en, this message translates to:
  /// **'The mobile network technology currently used for data, such as LTE or 5G NR.'**
  String get glossaryDataNetworkType;

  /// No description provided for @glossaryVoiceNetworkType.
  ///
  /// In en, this message translates to:
  /// **'The mobile network technology currently used for voice calls, such as LTE or 5G NR.'**
  String get glossaryVoiceNetworkType;

  /// No description provided for @glossaryDataState.
  ///
  /// In en, this message translates to:
  /// **'The current mobile-data connection state, such as Connected, Connecting, or Disconnected.'**
  String get glossaryDataState;

  /// No description provided for @glossarySignalLevel.
  ///
  /// In en, this message translates to:
  /// **'Android\'s general signal strength level, usually from 0 (none) to 4 (strong).'**
  String get glossarySignalLevel;

  /// No description provided for @glossaryBluetoothSupported.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has Bluetooth hardware and support.'**
  String get glossaryBluetoothSupported;

  /// No description provided for @glossaryBluetoothEnabled.
  ///
  /// In en, this message translates to:
  /// **'Whether the Bluetooth radio is turned on.'**
  String get glossaryBluetoothEnabled;

  /// No description provided for @glossaryDeviceName.
  ///
  /// In en, this message translates to:
  /// **'The name reported by the Bluetooth device.'**
  String get glossaryDeviceName;

  /// No description provided for @glossaryDeviceType.
  ///
  /// In en, this message translates to:
  /// **'The kind of Bluetooth radio: Classic (BR/EDR), Low Energy (BLE), or Dual mode (both).'**
  String get glossaryDeviceType;

  /// No description provided for @glossaryProfile.
  ///
  /// In en, this message translates to:
  /// **'The Bluetooth profile used by this connected device, which describes the kind of service it provides.'**
  String get glossaryProfile;

  /// No description provided for @glossaryLocationServices.
  ///
  /// In en, this message translates to:
  /// **'Whether Android\'s system Location switch is turned on.'**
  String get glossaryLocationServices;

  /// No description provided for @glossaryGpsProvider.
  ///
  /// In en, this message translates to:
  /// **'The GPS location provider uses satellite signals for precise position.'**
  String get glossaryGpsProvider;

  /// No description provided for @glossaryNetworkProvider.
  ///
  /// In en, this message translates to:
  /// **'The network location provider is enabled. It estimates position from Wi-Fi and cellular signals.'**
  String get glossaryNetworkProvider;

  /// No description provided for @glossaryPassiveProvider.
  ///
  /// In en, this message translates to:
  /// **'The passive location provider receives location updates from other apps without requesting its own.'**
  String get glossaryPassiveProvider;

  /// No description provided for @glossaryEnabledProviders.
  ///
  /// In en, this message translates to:
  /// **'The location providers Android currently allows to supply location information.'**
  String get glossaryEnabledProviders;

  /// No description provided for @glossaryProvider.
  ///
  /// In en, this message translates to:
  /// **'The location provider that produced this fix, such as GPS, network, passive, or fused.'**
  String get glossaryProvider;

  /// No description provided for @glossaryLatitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude in decimal degrees. Positive values are north of the equator; negative values are south.'**
  String get glossaryLatitude;

  /// No description provided for @glossaryLongitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude in decimal degrees. Positive values are east of the prime meridian; negative values are west.'**
  String get glossaryLongitude;

  /// No description provided for @glossaryAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Estimated horizontal accuracy radius in meters. Smaller values are more precise.'**
  String get glossaryAccuracy;

  /// No description provided for @glossaryAltitude.
  ///
  /// In en, this message translates to:
  /// **'Altitude above the reference ellipsoid in meters.'**
  String get glossaryAltitude;

  /// No description provided for @glossarySpeed.
  ///
  /// In en, this message translates to:
  /// **'Ground speed in meters per second.'**
  String get glossarySpeed;

  /// No description provided for @glossaryBearing.
  ///
  /// In en, this message translates to:
  /// **'Direction of movement in degrees clockwise from north, from 0 to 360.'**
  String get glossaryBearing;

  /// No description provided for @glossaryFixTime.
  ///
  /// In en, this message translates to:
  /// **'The time when the location fix was recorded.'**
  String get glossaryFixTime;

  /// No description provided for @glossarySatellitesVisible.
  ///
  /// In en, this message translates to:
  /// **'The number of GNSS satellites currently visible to the receiver.'**
  String get glossarySatellitesVisible;

  /// No description provided for @glossarySatellitesUsed.
  ///
  /// In en, this message translates to:
  /// **'The number of visible GNSS satellites used to calculate the latest fix.'**
  String get glossarySatellitesUsed;

  /// No description provided for @glossaryConstellations.
  ///
  /// In en, this message translates to:
  /// **'The satellite navigation systems contributing to GNSS, such as GPS, GLONASS, BeiDou, and Galileo, with satellite counts.'**
  String get glossaryConstellations;

  /// No description provided for @glossaryIpv4Address.
  ///
  /// In en, this message translates to:
  /// **'The public IPv4 address returned by ipify.org for this device\'s internet connection, if available.'**
  String get glossaryIpv4Address;

  /// No description provided for @glossaryIpv6Address.
  ///
  /// In en, this message translates to:
  /// **'The public IPv6 address returned by ipify.org, if the connection supports IPv6.'**
  String get glossaryIpv6Address;

  /// No description provided for @glossaryTransportWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi is a wireless local network technology used for internet and local connections.'**
  String get glossaryTransportWifi;

  /// No description provided for @glossaryTransportCellular.
  ///
  /// In en, this message translates to:
  /// **'Cellular uses a mobile carrier\'s radio network for calls and mobile data.'**
  String get glossaryTransportCellular;

  /// No description provided for @glossaryTransportEthernet.
  ///
  /// In en, this message translates to:
  /// **'Ethernet is a wired network connection, often through USB-C or a dock on phones.'**
  String get glossaryTransportEthernet;

  /// No description provided for @glossaryTransportVpn.
  ///
  /// In en, this message translates to:
  /// **'VPN stands for Virtual Private Network. Android routes traffic through a secure tunnel, and apps see the VPN as the active network.'**
  String get glossaryTransportVpn;

  /// No description provided for @glossaryTransportBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth is a short-range wireless technology. Android can use it for network access through Bluetooth tethering or a personal area network.'**
  String get glossaryTransportBluetooth;

  /// No description provided for @glossaryTransportWifiAware.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Aware lets nearby devices communicate directly without an access point.'**
  String get glossaryTransportWifiAware;

  /// No description provided for @glossaryTransportLowPan.
  ///
  /// In en, this message translates to:
  /// **'Low-Power WAN (LoWPAN) is a low-power wireless transport used for small IoT networks.'**
  String get glossaryTransportLowPan;

  /// No description provided for @glossaryTransportUsb.
  ///
  /// In en, this message translates to:
  /// **'USB networking carries network traffic over a USB cable or adapter.'**
  String get glossaryTransportUsb;

  /// No description provided for @glossaryTransportSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite networking uses a satellite link for connectivity, often in remote areas.'**
  String get glossaryTransportSatellite;

  /// No description provided for @glossaryTransportThread.
  ///
  /// In en, this message translates to:
  /// **'Thread is a low-power mesh networking protocol for smart-home devices. Android can use it as an IPv6 transport.'**
  String get glossaryTransportThread;

  /// No description provided for @glossaryBand24Ghz.
  ///
  /// In en, this message translates to:
  /// **'The 2.4 GHz band reaches farther and passes through walls better, but it is slower and more crowded.'**
  String get glossaryBand24Ghz;

  /// No description provided for @glossaryBand5Ghz.
  ///
  /// In en, this message translates to:
  /// **'The 5 GHz band is faster than 2.4 GHz with less interference, but has a shorter range.'**
  String get glossaryBand5Ghz;

  /// No description provided for @glossaryBand6Ghz.
  ///
  /// In en, this message translates to:
  /// **'The 6 GHz band is used by Wi-Fi 6E and Wi-Fi 7. It offers more spectrum and less congestion, with shorter range.'**
  String get glossaryBand6Ghz;

  /// No description provided for @glossaryBand60Ghz.
  ///
  /// In en, this message translates to:
  /// **'The 60 GHz band (WiGig) offers very high speeds over very short distances.'**
  String get glossaryBand60Ghz;

  /// No description provided for @glossaryStandardLegacy.
  ///
  /// In en, this message translates to:
  /// **'Older 802.11 standards before Wi-Fi 4. They are slow and now obsolete.'**
  String get glossaryStandardLegacy;

  /// No description provided for @glossaryStandard11n.
  ///
  /// In en, this message translates to:
  /// **'802.11n is Wi-Fi 4. It introduced MIMO and works on 2.4 GHz and 5 GHz.'**
  String get glossaryStandard11n;

  /// No description provided for @glossaryStandard11ac.
  ///
  /// In en, this message translates to:
  /// **'802.11ac is Wi-Fi 5. It brought faster speeds, mainly on the 5 GHz band.'**
  String get glossaryStandard11ac;

  /// No description provided for @glossaryStandard11ax.
  ///
  /// In en, this message translates to:
  /// **'802.11ax is Wi-Fi 6 or Wi-Fi 6E. It improves efficiency in crowded networks; 6E adds the 6 GHz band.'**
  String get glossaryStandard11ax;

  /// No description provided for @glossaryStandard11ad.
  ///
  /// In en, this message translates to:
  /// **'802.11ad is WiGig on 60 GHz. It is very fast over very short distances.'**
  String get glossaryStandard11ad;

  /// No description provided for @glossaryStandard11be.
  ///
  /// In en, this message translates to:
  /// **'802.11be is Wi-Fi 7. It offers higher speeds and lower latency using 2.4, 5, and 6 GHz.'**
  String get glossaryStandard11be;

  /// No description provided for @glossarySecurityOpen.
  ///
  /// In en, this message translates to:
  /// **'An open Wi-Fi network has no encryption or password, so nearby devices can potentially observe traffic.'**
  String get glossarySecurityOpen;

  /// No description provided for @glossarySecurityWep.
  ///
  /// In en, this message translates to:
  /// **'WEP is an obsolete and insecure Wi-Fi encryption standard that is easily broken.'**
  String get glossarySecurityWep;

  /// No description provided for @glossarySecurityPsk.
  ///
  /// In en, this message translates to:
  /// **'WPA/WPA2-PSK uses a shared password. WPA2 is stronger than the original WPA.'**
  String get glossarySecurityPsk;

  /// No description provided for @glossarySecurityEap.
  ///
  /// In en, this message translates to:
  /// **'Enterprise Wi-Fi uses EAP (Extensible Authentication Protocol) with a login server or certificate instead of one shared password.'**
  String get glossarySecurityEap;

  /// No description provided for @glossarySecuritySae.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Personal uses SAE (Simultaneous Authentication of Equals) to protect passwords against offline guessing.'**
  String get glossarySecuritySae;

  /// No description provided for @glossarySecurityOwe.
  ///
  /// In en, this message translates to:
  /// **'Enhanced Open (OWE) encrypts traffic on an open Wi-Fi network without requiring a shared password.'**
  String get glossarySecurityOwe;

  /// No description provided for @glossarySecurityOsen.
  ///
  /// In en, this message translates to:
  /// **'OSEN is a Hotspot 2.0 security mode for open mobile carrier Wi-Fi networks.'**
  String get glossarySecurityOsen;

  /// No description provided for @glossarySecurityWapiPsk.
  ///
  /// In en, this message translates to:
  /// **'WAPI-PSK is a Chinese WLAN security standard that uses a pre-shared key.'**
  String get glossarySecurityWapiPsk;

  /// No description provided for @glossarySecurityWapiCert.
  ///
  /// In en, this message translates to:
  /// **'WAPI-Cert is a Chinese WLAN security standard that uses certificates.'**
  String get glossarySecurityWapiCert;

  /// No description provided for @glossarySecurityEapWpa3Enterprise.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Enterprise uses EAP authentication with stronger cryptography for business networks.'**
  String get glossarySecurityEapWpa3Enterprise;

  /// No description provided for @glossarySecurityEapWpa3Enterprise192Bit.
  ///
  /// In en, this message translates to:
  /// **'WPA3-Enterprise 192-bit is a WPA3-Enterprise mode with 192-bit cryptographic strength.'**
  String get glossarySecurityEapWpa3Enterprise192Bit;

  /// No description provided for @glossarySecurityPasspointR1R2.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Passpoint (Hotspot 2.0) release 1 and 2 allow automatic secure roaming between participating hotspots.'**
  String get glossarySecurityPasspointR1R2;

  /// No description provided for @glossarySecurityPasspointR3.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Passpoint release 3 adds further security and privacy features for automatic hotspot roaming.'**
  String get glossarySecurityPasspointR3;

  /// No description provided for @glossarySecurityDpp.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Easy Connect (DPP, Device Provisioning Protocol) configures Wi-Fi devices securely with a QR code or NFC.'**
  String get glossarySecurityDpp;

  /// No description provided for @glossarySimTypeEsim.
  ///
  /// In en, this message translates to:
  /// **'An eSIM is an embedded, reprogrammable SIM chip built into the device. Carrier profiles are downloaded instead of swapping a card.'**
  String get glossarySimTypeEsim;

  /// No description provided for @glossarySimTypePhysicalSim.
  ///
  /// In en, this message translates to:
  /// **'A physical SIM is a removable card that stores the carrier subscription.'**
  String get glossarySimTypePhysicalSim;

  /// No description provided for @glossarySimStateAbsent.
  ///
  /// In en, this message translates to:
  /// **'No SIM card was detected in that slot.'**
  String get glossarySimStateAbsent;

  /// No description provided for @glossarySimStatePinRequired.
  ///
  /// In en, this message translates to:
  /// **'The SIM is locked and needs the SIM PIN to unlock.'**
  String get glossarySimStatePinRequired;

  /// No description provided for @glossarySimStatePukRequired.
  ///
  /// In en, this message translates to:
  /// **'The SIM is locked after too many wrong PIN attempts and needs the carrier PUK code.'**
  String get glossarySimStatePukRequired;

  /// No description provided for @glossarySimStateNetworkLocked.
  ///
  /// In en, this message translates to:
  /// **'The SIM is locked to a specific carrier network.'**
  String get glossarySimStateNetworkLocked;

  /// No description provided for @glossarySimStateReady.
  ///
  /// In en, this message translates to:
  /// **'The SIM is ready to use.'**
  String get glossarySimStateReady;

  /// No description provided for @glossarySimStateNotReady.
  ///
  /// In en, this message translates to:
  /// **'The SIM is present but not ready yet, for example while it is still initializing.'**
  String get glossarySimStateNotReady;

  /// No description provided for @glossarySimStatePermDisabled.
  ///
  /// In en, this message translates to:
  /// **'The SIM is permanently disabled by the carrier or system.'**
  String get glossarySimStatePermDisabled;

  /// No description provided for @glossarySimStateCardIoError.
  ///
  /// In en, this message translates to:
  /// **'The phone could not communicate with the SIM card.'**
  String get glossarySimStateCardIoError;

  /// No description provided for @glossarySimStateCardRestricted.
  ///
  /// In en, this message translates to:
  /// **'The SIM is restricted by carrier policy.'**
  String get glossarySimStateCardRestricted;

  /// No description provided for @glossaryDataStateDisconnected.
  ///
  /// In en, this message translates to:
  /// **'There is no active mobile-data connection.'**
  String get glossaryDataStateDisconnected;

  /// No description provided for @glossaryDataStateConnecting.
  ///
  /// In en, this message translates to:
  /// **'The phone is setting up a mobile-data connection.'**
  String get glossaryDataStateConnecting;

  /// No description provided for @glossaryDataStateConnected.
  ///
  /// In en, this message translates to:
  /// **'The mobile-data connection is active.'**
  String get glossaryDataStateConnected;

  /// No description provided for @glossaryDataStateSuspended.
  ///
  /// In en, this message translates to:
  /// **'The mobile-data connection is temporarily suspended.'**
  String get glossaryDataStateSuspended;

  /// No description provided for @glossaryDataStateDisconnecting.
  ///
  /// In en, this message translates to:
  /// **'The phone is tearing down the mobile-data connection.'**
  String get glossaryDataStateDisconnecting;

  /// No description provided for @glossaryDataStateHandover.
  ///
  /// In en, this message translates to:
  /// **'The mobile-data connection is moving between network technologies or cells.'**
  String get glossaryDataStateHandover;

  /// No description provided for @glossaryNetworkType5gNr.
  ///
  /// In en, this message translates to:
  /// **'5G NR (New Radio) is the fifth-generation cellular standard, offering higher speeds and lower latency than 4G.'**
  String get glossaryNetworkType5gNr;

  /// No description provided for @glossaryNetworkTypeLte.
  ///
  /// In en, this message translates to:
  /// **'LTE (Long Term Evolution) is the 4G cellular standard.'**
  String get glossaryNetworkTypeLte;

  /// No description provided for @glossaryNetworkTypeHspap.
  ///
  /// In en, this message translates to:
  /// **'HSPA+ is an evolved 3G data technology that is faster than basic HSPA.'**
  String get glossaryNetworkTypeHspap;

  /// No description provided for @glossaryNetworkTypeHspa.
  ///
  /// In en, this message translates to:
  /// **'HSPA (High Speed Packet Access) is a 3G mobile-data technology.'**
  String get glossaryNetworkTypeHspa;

  /// No description provided for @glossaryNetworkTypeHsdpa.
  ///
  /// In en, this message translates to:
  /// **'HSDPA (High Speed Downlink Packet Access) adds faster downloads to 3G UMTS networks.'**
  String get glossaryNetworkTypeHsdpa;

  /// No description provided for @glossaryNetworkTypeHsupa.
  ///
  /// In en, this message translates to:
  /// **'HSUPA (High Speed Uplink Packet Access) adds faster uploads to 3G UMTS networks.'**
  String get glossaryNetworkTypeHsupa;

  /// No description provided for @glossaryNetworkTypeUmts.
  ///
  /// In en, this message translates to:
  /// **'UMTS (Universal Mobile Telecommunications System) is a 3G cellular standard.'**
  String get glossaryNetworkTypeUmts;

  /// No description provided for @glossaryNetworkTypeTdScdma.
  ///
  /// In en, this message translates to:
  /// **'TD-SCDMA is a 3G cellular standard used mainly in China.'**
  String get glossaryNetworkTypeTdScdma;

  /// No description provided for @glossaryNetworkTypeEvdoB.
  ///
  /// In en, this message translates to:
  /// **'EVDO B (Evolution-Data Optimized revision B) is a faster 3G CDMA data standard.'**
  String get glossaryNetworkTypeEvdoB;

  /// No description provided for @glossaryNetworkTypeEvdoA.
  ///
  /// In en, this message translates to:
  /// **'EVDO A (Evolution-Data Optimized revision A) is a 3G CDMA data standard.'**
  String get glossaryNetworkTypeEvdoA;

  /// No description provided for @glossaryNetworkTypeEvdo0.
  ///
  /// In en, this message translates to:
  /// **'EVDO 0 (Evolution-Data Optimized revision 0) is an early 3G CDMA data standard.'**
  String get glossaryNetworkTypeEvdo0;

  /// No description provided for @glossaryNetworkTypeEhrpd.
  ///
  /// In en, this message translates to:
  /// **'eHRPD (Evolved High Rate Packet Data) is a CDMA/EVDO technology that interworks with LTE.'**
  String get glossaryNetworkTypeEhrpd;

  /// No description provided for @glossaryNetworkTypeIwlan.
  ///
  /// In en, this message translates to:
  /// **'IWLAN is Interworking WLAN, used for cellular services such as Wi-Fi calling over a Wi-Fi connection.'**
  String get glossaryNetworkTypeIwlan;

  /// No description provided for @glossaryNetworkTypeCdma.
  ///
  /// In en, this message translates to:
  /// **'CDMA (Code Division Multiple Access) is an older 2G/3G cellular standard.'**
  String get glossaryNetworkTypeCdma;

  /// No description provided for @glossaryNetworkTypeEdge.
  ///
  /// In en, this message translates to:
  /// **'EDGE (Enhanced Data rates for GSM Evolution) is a 2.5G mobile-data technology over GSM.'**
  String get glossaryNetworkTypeEdge;

  /// No description provided for @glossaryNetworkTypeGprs.
  ///
  /// In en, this message translates to:
  /// **'GPRS (General Packet Radio Service) is an early 2G mobile-data technology.'**
  String get glossaryNetworkTypeGprs;

  /// No description provided for @glossaryNetworkTypeGsm.
  ///
  /// In en, this message translates to:
  /// **'GSM (Global System for Mobile Communications) is a 2G cellular standard.'**
  String get glossaryNetworkTypeGsm;

  /// No description provided for @glossaryNetworkTypeIden.
  ///
  /// In en, this message translates to:
  /// **'iDEN (Integrated Digital Enhanced Network) is an older trunked radio and cellular technology.'**
  String get glossaryNetworkTypeIden;

  /// No description provided for @glossaryNetworkType1xRtt.
  ///
  /// In en, this message translates to:
  /// **'1xRTT is CDMA2000 1x, a 2.5G/3G CDMA data technology.'**
  String get glossaryNetworkType1xRtt;

  /// No description provided for @glossaryDeviceTypeClassic.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Classic (BR/EDR) is used for older audio and data profiles.'**
  String get glossaryDeviceTypeClassic;

  /// No description provided for @glossaryDeviceTypeLowEnergy.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth LE (Low Energy) is optimized for low-power devices such as sensors and wearables.'**
  String get glossaryDeviceTypeLowEnergy;

  /// No description provided for @glossaryDeviceTypeDual.
  ///
  /// In en, this message translates to:
  /// **'A dual-mode Bluetooth device supports both Bluetooth Classic and Bluetooth Low Energy.'**
  String get glossaryDeviceTypeDual;

  /// No description provided for @glossaryProfileHeadset.
  ///
  /// In en, this message translates to:
  /// **'The Headset profile carries headset audio and microphone signals.'**
  String get glossaryProfileHeadset;

  /// No description provided for @glossaryProfileA2dp.
  ///
  /// In en, this message translates to:
  /// **'A2DP (Advanced Audio Distribution Profile) streams high-quality stereo audio to headphones or speakers.'**
  String get glossaryProfileA2dp;

  /// No description provided for @glossaryProfileHealth.
  ///
  /// In en, this message translates to:
  /// **'The Health profile is used by Bluetooth medical devices.'**
  String get glossaryProfileHealth;

  /// No description provided for @glossaryProfileGatt.
  ///
  /// In en, this message translates to:
  /// **'GATT (Generic Attribute Profile) is the data-exchange protocol for Bluetooth Low Energy devices.'**
  String get glossaryProfileGatt;

  /// No description provided for @glossaryProfileGattServer.
  ///
  /// In en, this message translates to:
  /// **'The device acts as a GATT server, providing Bluetooth Low Energy data to another device.'**
  String get glossaryProfileGattServer;

  /// No description provided for @glossaryProfileHidDevice.
  ///
  /// In en, this message translates to:
  /// **'HID (Human Interface Device) is used by keyboards, mice, game controllers, and similar devices.'**
  String get glossaryProfileHidDevice;

  /// No description provided for @glossaryProfileSap.
  ///
  /// In en, this message translates to:
  /// **'SAP (SIM Access Profile) lets a car or another device use the phone SIM for calls.'**
  String get glossaryProfileSap;

  /// No description provided for @glossaryConstellationGps.
  ///
  /// In en, this message translates to:
  /// **'GPS is the United States Global Positioning System.'**
  String get glossaryConstellationGps;

  /// No description provided for @glossaryConstellationGlonass.
  ///
  /// In en, this message translates to:
  /// **'GLONASS is the Russian satellite navigation system.'**
  String get glossaryConstellationGlonass;

  /// No description provided for @glossaryConstellationBeidou.
  ///
  /// In en, this message translates to:
  /// **'BeiDou is the Chinese satellite navigation system.'**
  String get glossaryConstellationBeidou;

  /// No description provided for @glossaryConstellationGalileo.
  ///
  /// In en, this message translates to:
  /// **'Galileo is the European Union satellite navigation system.'**
  String get glossaryConstellationGalileo;

  /// No description provided for @glossaryConstellationQzss.
  ///
  /// In en, this message translates to:
  /// **'QZSS is the Japanese Quasi-Zenith Satellite System, which improves GPS coverage around Japan and the Asia-Pacific.'**
  String get glossaryConstellationQzss;

  /// No description provided for @glossaryConstellationSbas.
  ///
  /// In en, this message translates to:
  /// **'SBAS (Satellite Based Augmentation System) improves satellite positioning accuracy using geostationary satellites.'**
  String get glossaryConstellationSbas;

  /// No description provided for @glossaryConstellationNavic.
  ///
  /// In en, this message translates to:
  /// **'NavIC is India\'s regional satellite navigation system (Navigation with Indian Constellation).'**
  String get glossaryConstellationNavic;

  /// No description provided for @glossaryConstellationOther.
  ///
  /// In en, this message translates to:
  /// **'Another satellite navigation constellation that is not listed separately.'**
  String get glossaryConstellationOther;

  /// No description provided for @glossaryUnknown.
  ///
  /// In en, this message translates to:
  /// **'Android could not determine this value or does not recognize the reported value.'**
  String get glossaryUnknown;

  /// No description provided for @glossaryFusedProvider.
  ///
  /// In en, this message translates to:
  /// **'The fused location provider combines GPS, Wi-Fi, cellular, and sensor signals to estimate position efficiently.'**
  String get glossaryFusedProvider;

  /// No description provided for @glossaryAndroidVersion.
  ///
  /// In en, this message translates to:
  /// **'The Android release reported by this device. Newer releases expose more data, but permission and vendor rules still vary.'**
  String get glossaryAndroidVersion;

  /// No description provided for @glossaryApiLevel.
  ///
  /// In en, this message translates to:
  /// **'The numeric Android API level, for example 24 means Android 7.0 and 35 means Android 15.'**
  String get glossaryApiLevel;

  /// No description provided for @glossarySecurityPatch.
  ///
  /// In en, this message translates to:
  /// **'The Android security patch date. An old patch level can explain restricted or changed behavior.'**
  String get glossarySecurityPatch;

  /// No description provided for @glossaryWifiHardware.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has Wi-Fi hardware. When No, Wi-Fi rows stay Not available.'**
  String get glossaryWifiHardware;

  /// No description provided for @glossaryTelephonyHardware.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has cellular telephony hardware. When No, SIM and mobile-data rows stay Not available.'**
  String get glossaryTelephonyHardware;

  /// No description provided for @glossaryBluetoothHardware.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has Bluetooth hardware.'**
  String get glossaryBluetoothHardware;

  /// No description provided for @glossaryGpsHardware.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has GPS (satellite positioning) hardware.'**
  String get glossaryGpsHardware;

  /// No description provided for @glossaryEsimCapable.
  ///
  /// In en, this message translates to:
  /// **'Whether this device has an enabled eSIM chip. Checking this needs Android 9 or newer and never reads the EID or a profile identifier.'**
  String get glossaryEsimCapable;

  /// No description provided for @glossaryDownstreamBandwidth.
  ///
  /// In en, this message translates to:
  /// **'Android\'s estimated downstream (download) bandwidth for this network in kilobits per second. It is an estimate, not a speed test.'**
  String get glossaryDownstreamBandwidth;

  /// No description provided for @glossaryUpstreamBandwidth.
  ///
  /// In en, this message translates to:
  /// **'Android\'s estimated upstream (upload) bandwidth for this network in kilobits per second. It is an estimate, not a speed test.'**
  String get glossaryUpstreamBandwidth;

  /// No description provided for @glossaryAverageCn0.
  ///
  /// In en, this message translates to:
  /// **'Average carrier-to-noise density (C/N0) across visible satellites, in dB-Hz. Higher values mean a cleaner satellite signal.'**
  String get glossaryAverageCn0;

  /// No description provided for @glossaryConstellationAverageCn0.
  ///
  /// In en, this message translates to:
  /// **'Average C/N0 for each satellite constellation. Higher values mean a cleaner signal for that system.'**
  String get glossaryConstellationAverageCn0;

  /// No description provided for @glossaryMockLocation.
  ///
  /// In en, this message translates to:
  /// **'Whether this location came from a mock location app instead of real hardware. Mock locations are useful for testing but are not a real position.'**
  String get glossaryMockLocation;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'es',
    'he',
    'pt',
    'ro',
    'ru',
    'uk',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'he':
      return AppLocalizationsHe();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'uk':
      return AppLocalizationsUk();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
