// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'עודכן לאחרונה: $time';
  }

  @override
  String get loadFailed => 'לא ניתן היה לקרוא את פרטי המכשיר.';

  @override
  String get notAvailable => 'לא זמין';

  @override
  String get yes => 'כן';

  @override
  String get no => 'לא';

  @override
  String get grantPermission => 'הענקת הרשאה';

  @override
  String get openAppSettings => 'פתיחת ההגדרות';

  @override
  String get refreshAction => 'רענון';

  @override
  String get overviewTitle => 'סקירה';

  @override
  String get addressesTitle => 'ממשקים, IP ו-DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'סלולר ו-SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'מיקום ו-GPS';

  @override
  String get externalIpTitle => 'IP חיצוני';

  @override
  String get airplaneModeLabel => 'מצב טיסה';

  @override
  String get dataSaverLabel => 'חיסכון בנתונים';

  @override
  String get defaultNetworkLabel => 'רשת ברירת מחדל';

  @override
  String get defaultDataSubscriptionLabel => 'מינוי נתונים כברירת מחדל';

  @override
  String get defaultDataSimLabel => 'SIM נתונים כברירת מחדל';

  @override
  String get androidVersionLabel => 'גרסת Android';

  @override
  String get apiLevelLabel => 'רמת API';

  @override
  String get securityPatchLabel => 'עדכון אבטחה';

  @override
  String get deviceFeaturesGroupTitle => 'יכולות המכשיר';

  @override
  String get wifiHardwareLabel => 'חומרת Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'חומרת סלולר';

  @override
  String get bluetoothHardwareLabel => 'חומרת Bluetooth';

  @override
  String get gpsHardwareLabel => 'חומרת GPS';

  @override
  String get esimCapableLabel => 'תמיכה ב-eSIM';

  @override
  String get noActiveNetwork => 'אין רשת פעילה';

  @override
  String subscriptionIdValue(int id) {
    return 'מינוי $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'חריץ SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'רשת פעילה $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'התקן $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'רשת ברירת מחדל';

  @override
  String get networkInterfacesGroupTitle => 'ממשקי רשת';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'ממשקי רשת ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'ממשקי רשת לא פעילים ($count)';
  }

  @override
  String get transportsLabel => 'סוגי הובלה';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'סלולר';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'רשת WAN דלת-הספק';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'לוויין';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'יכולת גישה לאינטרנט';

  @override
  String get validatedCapabilityLabel => 'אינטרנט מאומת';

  @override
  String get captivePortalLabel => 'פורטל התחברות';

  @override
  String get meteredLabel => 'רשת מדודה';

  @override
  String get interfaceNameLabel => 'ממשק';

  @override
  String get linkAddressesLabel => 'כתובות מקומיות';

  @override
  String get routesLabel => 'מסלולים';

  @override
  String get dnsServersLabel => 'שרתי DNS';

  @override
  String get searchDomainsLabel => 'דומייני חיפוש';

  @override
  String get privateDnsLabel => 'DNS פרטי פעיל';

  @override
  String get privateDnsHostnameLabel => 'שם מארח של DNS פרטי';

  @override
  String get httpProxyLabel => 'פרוקסי HTTP';

  @override
  String get downstreamBandwidthLabel => 'רוחב פס הורדה (kbps)';

  @override
  String get upstreamBandwidthLabel => 'רוחב פס העלאה (kbps)';

  @override
  String get interfaceUpLabel => 'פעיל';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'כתובות';

  @override
  String get noInterfaces => 'אין ממשקי רשת זמינים';

  @override
  String get wifiEnabledLabel => 'Wi-Fi מופעל';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'עוצמת אות (dBm)';

  @override
  String get linkSpeedLabel => 'מהירות קישור (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'מהירות קישור הורדה (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'מהירות קישור העלאה (Mbps)';

  @override
  String get frequencyLabel => 'תדירות (MHz)';

  @override
  String get channelLabel => 'ערוץ';

  @override
  String get bandLabel => 'תחום תדרים';

  @override
  String get wifiStandardLabel => 'תקן Wi-Fi';

  @override
  String get securityTypeLabel => 'אבטחה';

  @override
  String get wifiBand24Ghz => '2.4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 מדור קודם';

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
  String get wifiSecurityOpen => 'פתוח';

  @override
  String get wifiSecurityWep => 'WEP';

  @override
  String get wifiSecurityPsk => 'WPA/WPA2-PSK';

  @override
  String get wifiSecurityEap => 'WPA/WPA2/WPA3-Enterprise (EAP)';

  @override
  String get wifiSecuritySae => 'WPA3-Personal (SAE)';

  @override
  String get wifiSecurityOwe => 'פתוח משופר (OWE)';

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
      'נדרשת הרשאת מיקום כדי לקרוא את פרטי חיבור ה-Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'שירותי המיקום כבויים; Android עשוי להסתיר את שם הרשת.';

  @override
  String get wifiPreciseLocationMessage =>
      'נדרשת הרשאת מיקום מדויקת כדי לקבל את שם רשת ה-Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'נתונים סלולריים מופעלים';

  @override
  String get carrierNameLabel => 'ספק סלולר';

  @override
  String get displayNameLabel => 'שם תצוגה';

  @override
  String get subscriptionIdLabel => 'מזהה מינוי';

  @override
  String get simSlotLabel => 'חריץ SIM';

  @override
  String get simTypeLabel => 'סוג SIM';

  @override
  String get mobileCountryCodeLabel => 'קוד מדינה נייד (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'קוד רשת נייד (MNC)';

  @override
  String get countryIsoLabel => 'קוד מדינה';

  @override
  String get roamingLabel => 'נדידה';

  @override
  String get simStateLabel => 'מצב SIM';

  @override
  String get dataNetworkTypeLabel => 'סוג רשת נתונים';

  @override
  String get voiceNetworkTypeLabel => 'סוג רשת קול';

  @override
  String get dataStateLabel => 'מצב נתונים';

  @override
  String get signalLevelLabel => 'רמת אות';

  @override
  String get signalDbmLabel => 'עוצמת אות (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'עוצמות אות';

  @override
  String get noSims => 'אין מידע SIM זמין';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM פיזי';

  @override
  String get simStateAbsent => 'לא קיים';

  @override
  String get simStatePinRequired => 'נדרש PIN';

  @override
  String get simStatePukRequired => 'נדרש PUK';

  @override
  String get simStateNetworkLocked => 'נעול לרשת';

  @override
  String get simStateReady => 'מוכן';

  @override
  String get simStateNotReady => 'לא מוכן';

  @override
  String get simStatePermDisabled => 'מושבת לצמיתות';

  @override
  String get simStateCardIoError => 'שגיאת קלט/פלט בכרטיס';

  @override
  String get simStateCardRestricted => 'כרטיס מוגבל';

  @override
  String get simStateUnknown => 'לא ידוע';

  @override
  String get dataStateDisconnected => 'מנותק';

  @override
  String get dataStateConnecting => 'מתחבר';

  @override
  String get dataStateConnected => 'מחובר';

  @override
  String get dataStateSuspended => 'מושהה';

  @override
  String get dataStateDisconnecting => 'מתנתק';

  @override
  String get dataStateHandoverInProgress => 'העברה בין רשתות בתהליך';

  @override
  String get dataStateUnknown => 'לא ידוע';

  @override
  String get phonePermissionRationale =>
      'נדרשת הרשאת מצב טלפון כדי לקבל פרטי SIM וסלולר.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth נתמך';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth מופעל';

  @override
  String get bondedDevicesGroupTitle => 'התקנים מותאמים';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'התקנים מותאמים ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'התקנים מחוברים';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'התקנים מחוברים ($count)';
  }

  @override
  String get deviceNameLabel => 'שם';

  @override
  String get deviceTypeLabel => 'סוג';

  @override
  String get profileLabel => 'פרופיל';

  @override
  String get noBondedDevices => 'אין התקנים מותאמים';

  @override
  String get noConnectedDevices => 'אין התקנים מחוברים';

  @override
  String get bluetoothDeviceTypeClassic => 'קלאסי';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'מצב כפול';

  @override
  String get bluetoothDeviceTypeUnknown => 'לא ידוע';

  @override
  String get bluetoothProfileHeadset => 'אוזניות';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'בריאות';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'שרת GATT';

  @override
  String get bluetoothProfileHidDevice => 'התקן HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'נדרשת הרשאת התקנים סמוכים כדי לקבל פרטי Bluetooth.';

  @override
  String get locationServicesLabel => 'שירותי מיקום';

  @override
  String get gpsProviderLabel => 'ספק GPS';

  @override
  String get networkProviderLabel => 'ספק רשת';

  @override
  String get passiveProviderLabel => 'ספק פסיבי';

  @override
  String get fusedProviderLabel => 'ספק משולב';

  @override
  String get providersLabel => 'ספקים פעילים';

  @override
  String get locationFixGroupTitle => 'מיקומים ידועים אחרונים';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'מיקומים ידועים אחרונים ($count)';
  }

  @override
  String get providerLabel => 'ספק';

  @override
  String get latitudeLabel => 'קו רוחב';

  @override
  String get longitudeLabel => 'קו אורך';

  @override
  String get accuracyLabel => 'דיוק (מ׳)';

  @override
  String get altitudeLabel => 'גובה (מ׳)';

  @override
  String get speedLabel => 'מהירות (מ/ש)';

  @override
  String get bearingLabel => 'כיוון (°)';

  @override
  String get fixTimeLabel => 'זמן קביעה';

  @override
  String get mockLocationLabel => 'מיקום מדומה';

  @override
  String get noLocationFixes => 'אין מיקום זמין';

  @override
  String get gnssGroupTitle => 'GNSS / לוויינים';

  @override
  String get satellitesVisibleLabel => 'לוויינים בטווח';

  @override
  String get satellitesUsedLabel => 'בשימוש בקביעה';

  @override
  String get constellationsLabel => 'מערכות לוויין';

  @override
  String get averageCn0Label => 'אות ממוצע (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label => 'אות לפי מערכת (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'לא ידוע';

  @override
  String get constellationOther => 'אחר';

  @override
  String get locationPermissionRationale =>
      'נדרשת הרשאת מיקום כדי לקבל פרטי מיקום של המכשיר.';

  @override
  String get preciseLocationRationale =>
      'נדרשת הרשאת מיקום מדויקת כדי לקבל פרטי לוויינים ב-GNSS.';

  @override
  String get externalIpDescription =>
      'כתובת ה-IP החיצונית אינה נקראת אוטומטית. לחצו על הכפתור כדי לשאול את ipify.org על כתובות ה-IPv4 וה-IPv6 הציבוריות. ipify.org יראה את כתובת ה-IP שלכם.';

  @override
  String get externalIpProviderNote =>
      'שירות: ipify.org (HTTPS, ביוזמתכם בלבד)';

  @override
  String get checkExternalIpButton => 'בדיקת IP חיצוני';

  @override
  String get checkingExternalIp => 'בודק IP חיצוני…';

  @override
  String get ipv4AddressLabel => 'כתובת IPv4';

  @override
  String get ipv6AddressLabel => 'כתובת IPv6';

  @override
  String get externalIpNotChecked => 'טרם נבדק';

  @override
  String get externalIpLookupFailed => 'הבקשה נכשלה';

  @override
  String get externalIpNoIpv6 => 'לא זמין — אין חיבור IPv6 או שהבקשה נכשלה';

  @override
  String get appearanceTitle => 'מראה';

  @override
  String get themeSystem => 'ברירת מחדל של המערכת';

  @override
  String get themeLight => 'בהיר';

  @override
  String get themeDark => 'כהה';

  @override
  String get languageTitle => 'שפה';

  @override
  String get languageDirectionNote =>
      'שפות מימין לשמאל מחליפות את כיוון הפריסה.';

  @override
  String versionValue(String version) {
    return 'גרסה $version';
  }

  @override
  String get close => 'סגירה';

  @override
  String get glossaryAirplaneMode =>
      'מצב טיסה מכבה את משדרי ה-Wi-Fi, הסלולר וה-Bluetooth, כך שהטלפון לא יכול להתחבר לרשתות עד שמכבים אותו.';

  @override
  String get glossaryDataSaver =>
      'חיסכון בנתונים של Android מגביל שימוש ברשת סלולרית ברקע עבור אפליקציות, אלא אם הותרה להן גישה בלתי מוגבלת.';

  @override
  String get glossaryDefaultNetwork =>
      'הרשת ש-Android מעדיף כרגע לתעבורת אינטרנט, למשל Wi-Fi או נתונים סלולריים. הערך מציג את סוגי ההובלה שלה.';

  @override
  String get glossaryDefaultDataSubscription =>
      'מזהה המינוי שבו Android משתמש כברירת מחדל לנתונים סלולריים, בדרך כלל ה-SIM או ה-eSIM הנבחרים.';

  @override
  String get glossaryDefaultDataSim =>
      'מזהה את ה-SIM או ה-eSIM שבהם Android משתמש כברירת מחדל לנתונים סלולריים. בסקירה מוצג שם ה-SIM; כאן מוצג האם המינוי הזה הוא ברירת המחדל.';

  @override
  String get glossaryTransports =>
      'סוגי קישורי הרשת שבהם משתמשת הרשת הזו, כגון Wi-Fi, סלולר, Ethernet, VPN או Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'האם Android סבור שהרשת הזו יכולה להגיע לאינטרנט.';

  @override
  String get glossaryValidatedInternet =>
      'האם Android אימת בהצלחה שלרשת הזו יש גישה פעילה לאינטרנט.';

  @override
  String get glossaryCaptivePortal =>
      'האם הרשת הזו נמצאת מאחורי פורטל התחברות, כגון עמוד כניסה של מלון או בית קפה.';

  @override
  String get glossaryMetered =>
      'האם הרשת הזו נחשבת למדודה, כלומר השימוש בנתונים עלול להיכלל במכסה או לעלות כסף.';

  @override
  String get glossaryInterfaceName =>
      'ממשק הרשת של המערכת המשמש לחיבור הזה, כגון wlan0 ל-Wi-Fi או rmnet0 לסלולר.';

  @override
  String get glossaryLocalAddresses =>
      'כתובות ה-IP ואורכי הקידומת שהוקצו למכשיר הזה ברשת, בסימון CIDR כגון 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'רשומות טבלת הניתוב של הרשת. כל שורה מציגה יעד, את השער שדרכו עוברות החבילות (מסומן בחץ) ואת ממשק היציאה בסוגריים.';

  @override
  String get glossaryDnsServers =>
      'שרתי מערכת שמות המתחם (DNS) שמתרגמים שמות מארח לכתובות IP.';

  @override
  String get glossarySearchDomains =>
      'סיומות דומיין ש-Android מוסיף כשמשתמשים בשם מארח קצר ברשת הזו.';

  @override
  String get glossaryPrivateDnsActive =>
      'האם ה-DNS הפרטי של Android (DNS over TLS) פעיל ברשת הזו.';

  @override
  String get glossaryPrivateDnsHostname =>
      'שם המארח של שרת ה-DNS הפרטי, אם Android משתמש בו.';

  @override
  String get glossaryHttpProxy =>
      'פרוקסי ה-HTTP שבו Android משתמש ברשת הזו, אם יש. בחיבור ישיר מוצג „לא זמין”.';

  @override
  String get glossaryInterfaceUp => 'האם ממשק הרשת פעיל ומסוגל להעביר תעבורה.';

  @override
  String get glossaryMtu =>
      'יחידת שידור מקסימלית (MTU): גודל חבילת ה-IP הגדול ביותר שהממשק יכול לשלוח בלי פיצול, בבייטים.';

  @override
  String get glossaryInterfaceAddresses =>
      'כתובות ה-IP שמוקצות כעת לממשק הרשת הזה.';

  @override
  String get glossaryWifiEnabled => 'האם משדר ה-Wi-Fi דלוק.';

  @override
  String get glossarySsid =>
      'SSID הוא שם רשת ה-Wi-Fi. Android עשוי להסתיר אותו ללא הרשאת מיקום או כששירותי המיקום כבויים.';

  @override
  String get glossaryWifiSignalStrength =>
      'עוצמת האות ב-dBm (דציבלים ביחס למיליוואט). ערכים קרובים ל-0 חזקים יותר; לדוגמה, ‎-40 dBm חזק יותר מ-‎-80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'מהירות הקישור הנוכחית בין הטלפון לנקודת הגישה ב-Wi-Fi, במגה-ביט לשנייה.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'מהירות קישור ההורדה (הקבלה) הנוכחית ב-Wi-Fi, במגה-ביט לשנייה.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'מהירות קישור ההעלאה (השידור) הנוכחית ב-Wi-Fi, במגה-ביט לשנייה.';

  @override
  String get glossaryFrequency => 'תדר המרכז של ערוץ ה-Wi-Fi, במגה-הרץ (MHz).';

  @override
  String get glossaryChannel => 'מספר ערוץ ה-Wi-Fi בתוך תחום התדרים שלו.';

  @override
  String get glossaryBand =>
      'תחום התדרים של ה-Wi-Fi בשימוש, כגון 2.4 GHz, 5 GHz, 6 GHz או 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'דור ה-Wi-Fi או תקן IEEE 802.11 שהחיבור משתמש בו, כגון Wi-Fi 5 (802.11ac) או Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity => 'פרוטוקול האבטחה שמגן על חיבור ה-Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'האם נתונים סלולריים מופעלים עבור מינוי הנתונים כברירת מחדל.';

  @override
  String get glossaryCarrierName =>
      'שם הספק השמור בפרופיל ה-SIM או ה-eSIM. מכשירים מסוימים עשויים להסתיר אותו או להשאירו ריק.';

  @override
  String get glossaryDisplayName =>
      'השם הגלוי למשתמש ש-Android מקצה ל-SIM או ל-eSIM הזה, לרוב שם הספק או תווית מותאמת.';

  @override
  String get glossarySubscriptionId =>
      'המזהה המספרי של Android למינוי ה-SIM או ה-eSIM הזה. הוא אינו מספר טלפון או ICCID.';

  @override
  String get glossarySimSlot =>
      'אינדקס חריץ ה-SIM הלוגי ש-Android מדווח למינוי הזה. הוא לא בהכרח מתאים למגש ה-SIM הפיזי.';

  @override
  String get glossarySimType =>
      'האם Android מדווח שהמינוי הזה הוא SIM מוטמע (eSIM) או SIM פיזי. השדה דורש Android 9 ומעלה.';

  @override
  String get glossaryMcc =>
      'קוד מדינה נייד (MCC): מספר בן שלוש ספרות שמזהה את המדינה של רשת הבית של ה-SIM.';

  @override
  String get glossaryMnc =>
      'קוד רשת נייד (MNC): ספרות שמזהות את הספק בתוך המדינה.';

  @override
  String get glossaryCountryIso =>
      'קוד המדינה לפי ISO המשויך ל-SIM או לרישום הנוכחי, כגון us או gb.';

  @override
  String get glossaryRoaming =>
      'האם הטלפון רשום כעת ברשת מחוץ לרשת הבית של ה-SIM.';

  @override
  String get glossarySimState =>
      'מצב כרטיס ה-SIM הנוכחי, כגון מוכן, נדרש PIN או לא קיים.';

  @override
  String get glossaryDataNetworkType =>
      'טכנולוגיית הרשת הסלולרית המשמשת כעת לנתונים, כגון LTE או 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'טכנולוגיית הרשת הסלולרית המשמשת כעת לשיחות קוליות, כגון LTE או 5G NR.';

  @override
  String get glossaryDataState =>
      'מצב חיבור הנתונים הסלולריים הנוכחי, כגון מחובר, מתחבר או מנותק.';

  @override
  String get glossarySignalLevel =>
      'רמת עוצמת האות הכללית של Android, בדרך כלל 0 (אין) עד 4 (חזק).';

  @override
  String get glossaryBluetoothSupported =>
      'האם למכשיר יש חומרת Bluetooth ותמיכה בו.';

  @override
  String get glossaryBluetoothEnabled => 'האם משדר ה-Bluetooth דלוק.';

  @override
  String get glossaryDeviceName => 'השם שמדווח על ידי התקן ה-Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'סוג משדר ה-Bluetooth: קלאסי (BR/EDR), צריכת אנרגיה נמוכה (BLE) או מצב כפול (שניהם).';

  @override
  String get glossaryProfile =>
      'פרופיל ה-Bluetooth שבו משתמש ההתקן המחובר, שמתאר את סוג השירות שהוא מספק.';

  @override
  String get glossaryLocationServices =>
      'האם מתג המיקום המערכתי של Android דלוק.';

  @override
  String get glossaryGpsProvider =>
      'ספק המיקום GPS משתמש באותות לוויין למיקום מדויק.';

  @override
  String get glossaryNetworkProvider =>
      'ספק מיקום הרשת פעיל. הוא מעריך מיקום לפי אותות Wi-Fi וסלולר.';

  @override
  String get glossaryPassiveProvider =>
      'ספק המיקום הפסיבי מקבל עדכוני מיקום מאפליקציות אחרות בלי לבקש מיקום משל עצמו.';

  @override
  String get glossaryEnabledProviders =>
      'ספקי המיקום ש-Android מאפשר להם כעת לספק מידע מיקום.';

  @override
  String get glossaryProvider =>
      'ספק המיקום שיצר את הקביעה הזו, כגון GPS, רשת, פסיבי או משולב.';

  @override
  String get glossaryLatitude =>
      'קו רוחב במעלות עשרוניות. ערכים חיוביים הם מצפון לקו המשווה; שליליים מדרום.';

  @override
  String get glossaryLongitude =>
      'קו אורך במעלות עשרוניות. ערכים חיוביים הם ממזרח לקו המרידיאן; שליליים ממערב.';

  @override
  String get glossaryAccuracy =>
      'רדיוס דיוק אופקי משוער במטרים. ערכים קטנים יותר מדויקים יותר.';

  @override
  String get glossaryAltitude => 'גובה מעל אליפסואיד הייחוס במטרים.';

  @override
  String get glossarySpeed => 'מהירות קרקעית במטרים לשנייה.';

  @override
  String get glossaryBearing =>
      'כיוון התנועה במעלות עם כיוון השעון מצפון, בין 0 ל-360.';

  @override
  String get glossaryFixTime => 'הזמן שבו נרשמה קביעת המיקום.';

  @override
  String get glossarySatellitesVisible =>
      'מספר לווייני ה-GNSS הנראים כעת למקלט.';

  @override
  String get glossarySatellitesUsed =>
      'מספר הלוויינים הנראים ששימשו לחישוב הקביעה האחרונה.';

  @override
  String get glossaryConstellations =>
      'מערכות הניווט בלוויין שמרכיבות את ה-GNSS, כגון GPS, GLONASS, BeiDou ו-Galileo, עם מספר הלוויינים.';

  @override
  String get glossaryIpv4Address =>
      'כתובת ה-IPv4 הציבורית שהחזיר ipify.org עבור חיבור האינטרנט של המכשיר, אם זמינה.';

  @override
  String get glossaryIpv6Address =>
      'כתובת ה-IPv6 הציבורית שהחזיר ipify.org, אם החיבור תומך ב-IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi היא טכנולוגיית רשת מקומית אלחוטית המשמשת לאינטרנט ולחיבורים מקומיים.';

  @override
  String get glossaryTransportCellular =>
      'סלולר משתמש ברשת הרדיו של מפעיל סלולרי לשיחות ולנתונים ניידים.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet הוא חיבור רשת קווי, לרוב דרך USB-C או עגינה בטלפונים.';

  @override
  String get glossaryTransportVpn =>
      'VPN פירושו רשת פרטית וירטואלית. Android מנתב תעבורה דרך מנהרה מאובטחת, והאפליקציות רואות את ה-VPN כרשת הפעילה.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth היא טכנולוגיה אלחוטית לטווח קצר. Android יכול להשתמש בה לגישה לרשת באמצעות שיתוף נתונים ב-Bluetooth או רשת אישית.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware מאפשר להתקנים סמוכים לתקשר ישירות בלי נקודת גישה.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) היא הובלה אלחוטית דלת-הספק לרשתות IoT קטנות.';

  @override
  String get glossaryTransportUsb =>
      'רשת USB מעבירה תעבורת רשת דרך כבל או מתאם USB.';

  @override
  String get glossaryTransportSatellite =>
      'רשת לוויינית משתמשת בקישור לוויין לקישוריות, לרוב באזורים מרוחקים.';

  @override
  String get glossaryTransportThread =>
      'Thread הוא פרוטוקול רשת מש (mesh) דלת-הספק להתקני בית חכם. Android יכול להשתמש בו כהובלת IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'תחום 2.4 GHz מגיע רחוק יותר ועובר קירות טוב יותר, אך הוא איטי וצפוף יותר.';

  @override
  String get glossaryBand5Ghz =>
      'תחום 5 GHz מהיר יותר מ-2.4 GHz ועם פחות הפרעות, אך טווחו קצר יותר.';

  @override
  String get glossaryBand6Ghz =>
      'תחום 6 GHz משמש את Wi-Fi 6E ו-Wi-Fi 7. הוא מציע יותר ספקטרום ופחות עומס, עם טווח קצר יותר.';

  @override
  String get glossaryBand60Ghz =>
      'תחום 60 GHz (WiGig) מציע מהירויות גבוהות מאוד לטווחים קצרים מאוד.';

  @override
  String get glossaryStandardLegacy =>
      'תקני 802.11 ישנים מלפני Wi-Fi 4. הם איטיים וכיום מיושנים.';

  @override
  String get glossaryStandard11n =>
      '802.11n הוא Wi-Fi 4. הוא הציג MIMO ופועל ב-2.4 GHz וב-5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac הוא Wi-Fi 5. הוא הביא מהירויות גבוהות יותר, בעיקר בתחום 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax הוא Wi-Fi 6 או Wi-Fi 6E. הוא משפר את היעילות ברשתות עמוסות; 6E מוסיף את תחום 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad הוא WiGig ב-60 GHz. הוא מהיר מאוד לטווחים קצרים מאוד.';

  @override
  String get glossaryStandard11be =>
      '802.11be הוא Wi-Fi 7. הוא מציע מהירויות גבוהות יותר והשהיה נמוכה יותר ב-2.4, 5 ו-6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'לרשת Wi-Fi פתוחה אין הצפנה או סיסמה, כך שהתקנים סמוכים עשויים לצפות בתעבורה.';

  @override
  String get glossarySecurityWep =>
      'WEP הוא תקן הצפנה מיושן ולא בטוח ל-Wi-Fi, שנפרץ בקלות.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK משתמש בסיסמה משותפת. WPA2 חזק יותר מ-WPA המקורי.';

  @override
  String get glossarySecurityEap =>
      'Wi-Fi ארגוני משתמש ב-EAP (פרוטוקול אימות נרחב) עם שרת התחברות או תעודה במקום סיסמה משותפת אחת.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal משתמש ב-SAE (אימות סימולטני של שווים) כדי להגן על סיסמאות מפני ניחוש לא מקוון.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) מצפין תעבורה ברשת Wi-Fi פתוחה בלי לדרוש סיסמה משותפת.';

  @override
  String get glossarySecurityOsen =>
      'OSEN הוא מצב אבטחה של Hotspot 2.0 לרשתות Wi-Fi פתוחות של ספקים סלולריים.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK הוא תקן אבטחה סיני ל-WLAN שמשתמש במפתח משותף מראש.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert הוא תקן אבטחה סיני ל-WLAN שמשתמש בתעודות.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise משתמש באימות EAP עם קריפטוגרפיה חזקה יותר לרשתות עסקיות.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192-bit הוא מצב של WPA3-Enterprise עם חוזק קריפטוגרפי של 192 ביט.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) גרסאות 1 ו-2 מאפשרות נדידה מאובטחת אוטומטית בין נקודות חמות משתתפות.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint גרסה 3 מוסיפה תכונות אבטחה ופרטיות נוספות לנדידה אוטומטית בין נקודות חמות.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, פרוטוקול אספקת התקנים) מגדיר התקני Wi-Fi בצורה מאובטחת באמצעות קוד QR או NFC.';

  @override
  String get glossarySimTypeEsim =>
      'eSIM הוא שבב SIM מוטמע וניתן לתכנות מחדש, הבנוי בתוך המכשיר. פרופילי ספק מורדים במקום להחליף כרטיס.';

  @override
  String get glossarySimTypePhysicalSim =>
      'SIM פיזי הוא כרטיס נשלף שמאחסן את המינוי של הספק.';

  @override
  String get glossarySimStateAbsent => 'לא זוהה כרטיס SIM בחריץ הזה.';

  @override
  String get glossarySimStatePinRequired =>
      'ה-SIM נעול וזקוק ל-PIN כדי להיפתח.';

  @override
  String get glossarySimStatePukRequired =>
      'ה-SIM נעול לאחר יותר מדי ניסיונות PIN שגויים וזקוק לקוד PUK של הספק.';

  @override
  String get glossarySimStateNetworkLocked => 'ה-SIM נעול לרשת ספק מסוימת.';

  @override
  String get glossarySimStateReady => 'ה-SIM מוכן לשימוש.';

  @override
  String get glossarySimStateNotReady =>
      'ה-SIM קיים אך עדיין לא מוכן, למשל בזמן אתחול.';

  @override
  String get glossarySimStatePermDisabled =>
      'ה-SIM מושבת לצמיתות על ידי הספק או המערכת.';

  @override
  String get glossarySimStateCardIoError =>
      'הטלפון לא הצליח לתקשר עם כרטיס ה-SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'ה-SIM מוגבל על ידי מדיניות הספק.';

  @override
  String get glossaryDataStateDisconnected => 'אין חיבור נתונים סלולריים פעיל.';

  @override
  String get glossaryDataStateConnecting =>
      'הטלפון מקים חיבור נתונים סלולריים.';

  @override
  String get glossaryDataStateConnected => 'חיבור הנתונים הסלולריים פעיל.';

  @override
  String get glossaryDataStateSuspended =>
      'חיבור הנתונים הסלולריים מושהה זמנית.';

  @override
  String get glossaryDataStateDisconnecting =>
      'הטלפון מפרק את חיבור הנתונים הסלולריים.';

  @override
  String get glossaryDataStateHandover =>
      'חיבור הנתונים עובר בין טכנולוגיות רשת או תאים שונים.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) הוא תקן הדור החמישי, עם מהירויות גבוהות יותר והשהיה נמוכה יותר מ-4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) הוא תקן הדור הרביעי (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ היא טכנולוגיית דור 3 משופרת ומהירה יותר מ-HSPA בסיסי.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) היא טכנולוגיית נתונים בדור 3.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) מוסיף הורדות מהירות יותר לרשתות UMTS בדור 3.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) מוסיף העלאות מהירות יותר לרשתות UMTS בדור 3.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) הוא תקן סלולרי בדור 3.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA הוא תקן סלולרי בדור 3 שנפוץ בעיקר בסין.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized גרסה B) הוא תקן נתונים מהיר יותר בדור 3 של CDMA.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized גרסה A) הוא תקן נתונים בדור 3 של CDMA.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized גרסה 0) הוא תקן נתונים מוקדם בדור 3 של CDMA.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) היא טכנולוגיית CDMA/EVDO שמשתלבת עם LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN הוא Interworking WLAN, המשמש לשירותים סלולריים כמו שיחות Wi-Fi דרך חיבור Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) הוא תקן סלולרי ישן יותר של דורות 2 ו-3.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) היא טכנולוגיית נתונים של דור 2.5 מעל GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) היא טכנולוגיית נתונים מוקדמת של דור 2.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) הוא תקן סלולרי של דור 2.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) היא טכנולוגיית רדיו trunked וסלולר ישנה יותר.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT הוא CDMA2000 1x, טכנולוגיית נתונים של דור 2.5/3 ב-CDMA.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth קלאסי (BR/EDR) משמש לפרופילי שמע ונתונים ישנים יותר.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) מותאם להתקנים דלתי-הספק כגון חיישנים ומכשירים לבישים.';

  @override
  String get glossaryDeviceTypeDual =>
      'התקן Bluetooth במצב כפול תומך גם ב-Bluetooth קלאסי וגם ב-Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'פרופיל האוזניות מעביר אותות שמע ומיקרופון של אוזניות.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) מעביר שמע סטריאו באיכות גבוהה לאוזניות או לרמקולים.';

  @override
  String get glossaryProfileHealth =>
      'פרופיל הבריאות משמש להתקנים רפואיים ב-Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) הוא פרוטוקול החלפת הנתונים של התקני Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'ההתקן פועל כשרת GATT ומספק נתוני Bluetooth Low Energy להתקן אחר.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) משמש מקלדות, עכברים, בקרי משחקים והתקנים דומים.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) מאפשר לרכב או להתקן אחר להשתמש ב-SIM של הטלפון לשיחות.';

  @override
  String get glossaryConstellationGps =>
      'GPS היא מערכת מיקום גלובלית של ארצות הברית.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS היא מערכת ניווט הלוויינים הרוסית.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou היא מערכת ניווט הלוויינים הסינית.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo היא מערכת ניווט הלוויינים של האיחוד האירופי.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS היא מערכת הלוויינים Quasi-Zenith היפנית, שמשפרת את כיסוי ה-GPS ביפן ובאזור אסיה-פסיפיק.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (מערכת הגברה מבוססת לוויין) משפרת את דיוק המיקום בעזרת לוויינים גיאוסטציונריים.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC היא מערכת ניווט הלוויינים האזורית של הודו (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'מערכת ניווט לוויינית נוספת שלא מוצגת בנפרד.';

  @override
  String get glossaryUnknown =>
      'Android לא הצליח לקבוע את הערך הזה או אינו מזהה את הערך שדווח.';

  @override
  String get glossaryFusedProvider =>
      'ספק המיקום המשולב משלב אותות GPS, Wi-Fi, סלולר וחיישנים כדי להעריך מיקום ביעילות.';

  @override
  String get glossaryAndroidVersion =>
      'גרסת ה-Android שמדווחת על ידי המכשיר. גרסאות חדשות חושפות יותר מידע, אך הרשאות ומדיניות ספק משתנות.';

  @override
  String get glossaryApiLevel =>
      'רמת ה-API המספרית של Android, למשל 24 פירושה Android 7.0 ו-35 פירושה Android 15.';

  @override
  String get glossarySecurityPatch =>
      'תאריך עדכון האבטחה של Android. עדכון ישן יכול להסביר התנהגות מוגבלת או שונה.';

  @override
  String get glossaryWifiHardware =>
      'האם למכשיר יש חומרת Wi-Fi. כשהערך „לא”, שורות Wi-Fi יישארו „לא זמין”.';

  @override
  String get glossaryTelephonyHardware =>
      'האם למכשיר יש חומרת טלפוניה סלולרית. כשהערך „לא”, שורות SIM ונתונים סלולריים יישארו „לא זמין”.';

  @override
  String get glossaryBluetoothHardware => 'האם למכשיר יש חומרת Bluetooth.';

  @override
  String get glossaryGpsHardware => 'האם למכשיר יש חומרת GPS (מיקום בלוויין).';

  @override
  String get glossaryEsimCapable =>
      'האם למכשיר יש שבב eSIM פעיל. הבדיקה דורשת Android 9 ומעלה ואינה קוראת את ה-EID או מזהה פרופיל.';

  @override
  String get glossaryDownstreamBandwidth =>
      'רוחב הפס היורד (הורדה) המשוער של Android לרשת הזו בקילוביט לשנייה. זהו אומדן, לא בדיקת מהירות.';

  @override
  String get glossaryUpstreamBandwidth =>
      'רוחב הפס העולה (העלאה) המשוער של Android לרשת הזו בקילוביט לשנייה. זהו אומדן, לא בדיקת מהירות.';

  @override
  String get glossaryAverageCn0 =>
      'ממוצע צפיפות נושא-לרעש (C/N0) של הלוויינים הנראים, ב-dB-Hz. ערכים גבוהים יותר מעידים על אות נקי יותר.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'ממוצע C/N0 לכל מערכת לוויינים. ערכים גבוהים יותר מעידים על אות נקי יותר באותה מערכת.';

  @override
  String get glossaryMockLocation =>
      'האם המיקום הזה הגיע מאפליקציית מיקום מדומה ולא מחומרה אמיתית. מיקומים מדומים שימושיים לבדיקות אך אינם מיקום אמיתי.';
}
