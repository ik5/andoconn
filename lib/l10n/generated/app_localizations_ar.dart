// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'آخر تحديث: $time';
  }

  @override
  String get loadFailed => 'تعذّرت قراءة معلومات الجهاز.';

  @override
  String get notAvailable => 'غير متاح';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get grantPermission => 'منح الإذن';

  @override
  String get openAppSettings => 'فتح الإعدادات';

  @override
  String get refreshAction => 'تحديث';

  @override
  String get overviewTitle => 'نظرة عامة';

  @override
  String get addressesTitle => 'الواجهات وعناوين IP وDNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'الشبكة الخلوية وSIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'الموقع وGPS';

  @override
  String get externalIpTitle => 'IP الخارجي';

  @override
  String get airplaneModeLabel => 'وضع الطيران';

  @override
  String get dataSaverLabel => 'توفير البيانات';

  @override
  String get defaultNetworkLabel => 'الشبكة الافتراضية';

  @override
  String get defaultDataSubscriptionLabel => 'اشتراك البيانات الافتراضي';

  @override
  String get defaultDataSimLabel => 'شريحة البيانات الافتراضية';

  @override
  String get androidVersionLabel => 'إصدار Android';

  @override
  String get apiLevelLabel => 'مستوى API';

  @override
  String get securityPatchLabel => 'تحديث الأمان';

  @override
  String get deviceFeaturesGroupTitle => 'ميزات الجهاز';

  @override
  String get wifiHardwareLabel => 'عتاد Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'عتاد الشبكة الخلوية';

  @override
  String get bluetoothHardwareLabel => 'عتاد Bluetooth';

  @override
  String get gpsHardwareLabel => 'عتاد GPS';

  @override
  String get esimCapableLabel => 'يدعم eSIM';

  @override
  String get noActiveNetwork => 'لا توجد شبكة نشطة';

  @override
  String subscriptionIdValue(int id) {
    return 'الاشتراك $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'منفذ SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'الشبكة النشطة $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'الجهاز $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'الشبكة الافتراضية';

  @override
  String get networkInterfacesGroupTitle => 'واجهات الشبكة';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'واجهات الشبكة ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'واجهات الشبكة غير النشطة ($count)';
  }

  @override
  String get transportsLabel => 'أنواع النقل';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'خلوي';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'شبكة WAN منخفضة الطاقة';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'الأقمار الصناعية';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'إمكانية الوصول إلى الإنترنت';

  @override
  String get validatedCapabilityLabel => 'إنترنت موثّق';

  @override
  String get captivePortalLabel => 'بوابة تسجيل الدخول';

  @override
  String get meteredLabel => 'شبكة محدودة الاستخدام';

  @override
  String get interfaceNameLabel => 'الواجهة';

  @override
  String get linkAddressesLabel => 'العناوين المحلية';

  @override
  String get routesLabel => 'المسارات';

  @override
  String get dnsServersLabel => 'خوادم DNS';

  @override
  String get searchDomainsLabel => 'نطاقات البحث';

  @override
  String get privateDnsLabel => 'DNS الخاص مفعّل';

  @override
  String get privateDnsHostnameLabel => 'اسم مضيف DNS الخاص';

  @override
  String get httpProxyLabel => 'وسيط HTTP';

  @override
  String get downstreamBandwidthLabel => 'عرض النطاق للتنزيل (kbps)';

  @override
  String get upstreamBandwidthLabel => 'عرض النطاق للرفع (kbps)';

  @override
  String get interfaceUpLabel => 'نشطة';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'العناوين';

  @override
  String get noInterfaces => 'لا توجد واجهات متاحة';

  @override
  String get wifiEnabledLabel => 'Wi-Fi مفعّل';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'قوة الإشارة (dBm)';

  @override
  String get linkSpeedLabel => 'سرعة الرابط (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'سرعة رابط الاستقبال (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'سرعة رابط الإرسال (Mbps)';

  @override
  String get frequencyLabel => 'التردد (MHz)';

  @override
  String get channelLabel => 'القناة';

  @override
  String get bandLabel => 'النطاق';

  @override
  String get wifiStandardLabel => 'معيار Wi-Fi';

  @override
  String get securityTypeLabel => 'الأمان';

  @override
  String get wifiBand24Ghz => '2.4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 القديم';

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
  String get wifiSecurityOpen => 'مفتوحة';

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
      'إذن الموقع مطلوب لقراءة تفاصيل اتصال Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'خدمات الموقع متوقفة؛ قد يخفي Android اسم الشبكة.';

  @override
  String get wifiPreciseLocationMessage =>
      'إذن الموقع الدقيق مطلوب لاسم شبكة Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'بيانات الجوال مفعّلة';

  @override
  String get carrierNameLabel => 'المشغّل';

  @override
  String get displayNameLabel => 'الاسم المعروض';

  @override
  String get subscriptionIdLabel => 'معرّف الاشتراك';

  @override
  String get simSlotLabel => 'منفذ SIM';

  @override
  String get simTypeLabel => 'نوع SIM';

  @override
  String get mobileCountryCodeLabel => 'رمز الدولة للجوال (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'رمز شبكة الجوال (MNC)';

  @override
  String get countryIsoLabel => 'رمز الدولة';

  @override
  String get roamingLabel => 'التجوال';

  @override
  String get simStateLabel => 'حالة SIM';

  @override
  String get dataNetworkTypeLabel => 'نوع شبكة البيانات';

  @override
  String get voiceNetworkTypeLabel => 'نوع شبكة الصوت';

  @override
  String get dataStateLabel => 'حالة البيانات';

  @override
  String get signalLevelLabel => 'مستوى الإشارة';

  @override
  String get signalDbmLabel => 'قوة الإشارة (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'قوة الإشارات';

  @override
  String get noSims => 'لا تتوفر معلومات SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM فعلية';

  @override
  String get simStateAbsent => 'غير موجودة';

  @override
  String get simStatePinRequired => 'مطلوب PIN';

  @override
  String get simStatePukRequired => 'مطلوب PUK';

  @override
  String get simStateNetworkLocked => 'مقفلة على الشبكة';

  @override
  String get simStateReady => 'جاهزة';

  @override
  String get simStateNotReady => 'غير جاهزة';

  @override
  String get simStatePermDisabled => 'معطّلة نهائيًا';

  @override
  String get simStateCardIoError => 'خطأ إدخال/إخراج في البطاقة';

  @override
  String get simStateCardRestricted => 'البطاقة مقيّدة';

  @override
  String get simStateUnknown => 'غير معروفة';

  @override
  String get dataStateDisconnected => 'غير متصلة';

  @override
  String get dataStateConnecting => 'جارٍ الاتصال';

  @override
  String get dataStateConnected => 'متصلة';

  @override
  String get dataStateSuspended => 'معلّقة مؤقتًا';

  @override
  String get dataStateDisconnecting => 'جارٍ قطع الاتصال';

  @override
  String get dataStateHandoverInProgress => 'جارٍ النقل بين الشبكات';

  @override
  String get dataStateUnknown => 'غير معروفة';

  @override
  String get phonePermissionRationale =>
      'إذن حالة الهاتف مطلوب لتفاصيل SIM والشبكة الخلوية.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth مدعوم';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth مفعّل';

  @override
  String get bondedDevicesGroupTitle => 'الأجهزة المقترنة';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'الأجهزة المقترنة ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'الأجهزة المتصلة';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'الأجهزة المتصلة ($count)';
  }

  @override
  String get deviceNameLabel => 'الاسم';

  @override
  String get deviceTypeLabel => 'النوع';

  @override
  String get profileLabel => 'الملف التعريفي';

  @override
  String get noBondedDevices => 'لا توجد أجهزة مقترنة';

  @override
  String get noConnectedDevices => 'لا توجد أجهزة متصلة';

  @override
  String get bluetoothDeviceTypeClassic => 'كلاسيكي';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'الوضع المزدوج';

  @override
  String get bluetoothDeviceTypeUnknown => 'غير معروف';

  @override
  String get bluetoothProfileHeadset => 'سماعة رأس';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'الصحة';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'خادم GATT';

  @override
  String get bluetoothProfileHidDevice => 'جهاز HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'إذن الأجهزة القريبة مطلوب لتفاصيل Bluetooth.';

  @override
  String get locationServicesLabel => 'خدمات الموقع';

  @override
  String get gpsProviderLabel => 'مزوّد GPS';

  @override
  String get networkProviderLabel => 'مزوّد الشبكة';

  @override
  String get passiveProviderLabel => 'المزوّد السلبي';

  @override
  String get fusedProviderLabel => 'المزوّد المدمج';

  @override
  String get providersLabel => 'المزوّدون المفعّلون';

  @override
  String get locationFixGroupTitle => 'آخر المواقع المعروفة';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'آخر المواقع المعروفة ($count)';
  }

  @override
  String get providerLabel => 'المزوّد';

  @override
  String get latitudeLabel => 'خط العرض';

  @override
  String get longitudeLabel => 'خط الطول';

  @override
  String get accuracyLabel => 'الدقة (م)';

  @override
  String get altitudeLabel => 'الارتفاع (م)';

  @override
  String get speedLabel => 'السرعة (م/ث)';

  @override
  String get bearingLabel => 'الاتجاه (°)';

  @override
  String get fixTimeLabel => 'وقت التحديد';

  @override
  String get mockLocationLabel => 'موقع وهمي';

  @override
  String get noLocationFixes => 'لا يوجد موقع متاح';

  @override
  String get gnssGroupTitle => 'GNSS / الأقمار الصناعية';

  @override
  String get satellitesVisibleLabel => 'الأقمار المرئية';

  @override
  String get satellitesUsedLabel => 'المستخدمة في التحديد';

  @override
  String get constellationsLabel => 'الأنظمة';

  @override
  String get averageCn0Label => 'متوسط الإشارة (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label => 'إشارة كل نظام (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'غير معروف';

  @override
  String get constellationOther => 'أخرى';

  @override
  String get locationPermissionRationale =>
      'إذن الموقع مطلوب لتفاصيل موقع الجهاز.';

  @override
  String get preciseLocationRationale =>
      'إذن الموقع الدقيق مطلوب لتفاصيل أقمار GNSS.';

  @override
  String get externalIpDescription =>
      'لا يتم قراءة IP الخارجي تلقائيًا. اضغط الزر للاستعلام من ipify.org عن عناوين IPv4 وIPv6 العامة. سيرى ipify.org عنوان IP الخاص بك.';

  @override
  String get externalIpProviderNote =>
      'الخدمة: ipify.org (HTTPS، عند الطلب فقط)';

  @override
  String get checkExternalIpButton => 'فحص IP الخارجي';

  @override
  String get checkingExternalIp => 'جارٍ فحص IP الخارجي…';

  @override
  String get ipv4AddressLabel => 'عنوان IPv4';

  @override
  String get ipv6AddressLabel => 'عنوان IPv6';

  @override
  String get externalIpNotChecked => 'لم يُفحص بعد';

  @override
  String get externalIpLookupFailed => 'فشل الطلب';

  @override
  String get externalIpNoIpv6 => 'غير متاح — لا يوجد اتصال IPv6 أو فشل الطلب';

  @override
  String get appearanceTitle => 'المظهر';

  @override
  String get themeSystem => 'افتراضي النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageDirectionNote =>
      'اللغات التي تُكتب من اليمين إلى اليسار تعكس اتجاه التخطيط.';

  @override
  String versionValue(String version) {
    return 'الإصدار $version';
  }

  @override
  String get close => 'إغلاق';

  @override
  String get glossaryAirplaneMode =>
      'يوقف وضع الطيران موجات Wi-Fi والشبكة الخلوية وBluetooth، فلا يستطيع الهاتف الاتصال بالشبكات حتى يتم إيقافه.';

  @override
  String get glossaryDataSaver =>
      'يحدّ توفير البيانات في Android من استخدام التطبيقات لبيانات الجوال في الخلفية، إلا إذا سُمح لها بوصول غير مقيّد.';

  @override
  String get glossaryDefaultNetwork =>
      'الشبكة التي يفضّلها Android حاليًا لحركة الإنترنت، مثل Wi-Fi أو بيانات الجوال. تعرض القيمة أنواع النقل الخاصة بها.';

  @override
  String get glossaryDefaultDataSubscription =>
      'معرّف الاشتراك الذي يستخدمه Android افتراضيًا لبيانات الجوال، عادةً شريحة SIM أو eSIM المختارة.';

  @override
  String get glossaryDefaultDataSim =>
      'يحدد شريحة SIM أو eSIM التي يستخدمها Android افتراضيًا لبيانات الجوال. في النظرة العامة يظهر اسم الشريحة؛ وهنا يظهر ما إذا كان هذا الاشتراك هو الافتراضي.';

  @override
  String get glossaryTransports =>
      'أنواع روابط الشبكة التي تستخدمها هذه الشبكة، مثل Wi-Fi أو الخلوية أو Ethernet أو VPN أو Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'ما إذا كان Android يعتقد أن هذه الشبكة تستطيع الوصول إلى الإنترنت.';

  @override
  String get glossaryValidatedInternet =>
      'ما إذا كان Android قد تحقّق بنجاح من أن هذه الشبكة تملك وصولًا فعليًا إلى الإنترنت.';

  @override
  String get glossaryCaptivePortal =>
      'ما إذا كانت هذه الشبكة خلف بوابة تسجيل دخول، مثل صفحة فندق أو مقهى.';

  @override
  String get glossaryMetered =>
      'ما إذا كانت هذه الشبكة تُعدّ محدودة الاستخدام، أي أن استهلاك البيانات قد يُحسب ضمن حد أو يكلّف أكثر.';

  @override
  String get glossaryInterfaceName =>
      'واجهة الشبكة في النظام المستخدمة لهذا الاتصال، مثل wlan0 لـ Wi-Fi أو rmnet0 للخلوية.';

  @override
  String get glossaryLocalAddresses =>
      'عناوين IP وأطوال البادئات المعيّنة لهذا الجهاز على الشبكة، بترميز CIDR مثل 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'إدخالات جدول التوجيه لهذه الشبكة. يعرض كل سطر وجهة، والبوابة التي تمر عبرها الحزم (بسهم)، وواجهة الخروج بين قوسين.';

  @override
  String get glossaryDnsServers =>
      'خوادم نظام أسماء النطاقات (DNS) المستخدمة لتحويل أسماء المضيفين إلى عناوين IP.';

  @override
  String get glossarySearchDomains =>
      'لواحق النطاقات التي يضيفها Android عند استخدام اسم مضيف قصير على هذه الشبكة.';

  @override
  String get glossaryPrivateDnsActive =>
      'ما إذا كان DNS الخاص في Android (DNS عبر TLS) مفعّلًا لهذه الشبكة.';

  @override
  String get glossaryPrivateDnsHostname =>
      'اسم مضيف خادم DNS الخاص، إذا كان Android يستخدم واحدًا.';

  @override
  String get glossaryHttpProxy =>
      'وسيط HTTP الذي يستخدمه Android لهذه الشبكة، إن وُجد. يظهر الاتصال المباشر كغير متاح.';

  @override
  String get glossaryInterfaceUp =>
      'ما إذا كانت واجهة الشبكة نشطة وقادرة على تمرير الحركة.';

  @override
  String get glossaryMtu =>
      'وحدة الإرسال القصوى (MTU): أكبر حجم لحزمة IP يمكن للواجهة إرساله دون تجزئة، بالبايت.';

  @override
  String get glossaryInterfaceAddresses =>
      'عناوين IP المعيّنة حاليًا لواجهة الشبكة هذه.';

  @override
  String get glossaryWifiEnabled => 'ما إذا كان راديو Wi-Fi مشغّلًا.';

  @override
  String get glossarySsid =>
      'SSID هو اسم شبكة Wi-Fi. قد يخفيه Android بدون إذن الموقع أو عند إيقاف خدمات الموقع.';

  @override
  String get glossaryWifiSignalStrength =>
      'قوة الإشارة بوحدة dBm (ديسيبل نسبةً إلى ملي واط). القيم الأقرب إلى 0 أقوى؛ مثلًا ‎−40 dBm أقوى من ‎−80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'سرعة رابط Wi-Fi الحالية بين الهاتف ونقطة الوصول، بالميغابت في الثانية.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'سرعة رابط الاستقبال (التنزيل) الحالية لـ Wi-Fi، بالميغابت في الثانية.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'سرعة رابط الإرسال (الرفع) الحالية لـ Wi-Fi، بالميغابت في الثانية.';

  @override
  String get glossaryFrequency =>
      'التردد المركزي لقناة Wi-Fi، بالميغاهرتز (MHz).';

  @override
  String get glossaryChannel => 'رقم قناة Wi-Fi داخل نطاق ترددها.';

  @override
  String get glossaryBand =>
      'نطاق تردد Wi-Fi المستخدم، مثل 2.4 GHz أو 5 GHz أو 6 GHz أو 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'جيل Wi-Fi أو معيار IEEE 802.11 الذي يستخدمه الاتصال، مثل Wi-Fi 5 (802.11ac) أو Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'بروتوكول الأمان المستخدم لحماية اتصال Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'ما إذا كانت بيانات الجوال مفعّلة لاشتراك البيانات الافتراضي.';

  @override
  String get glossaryCarrierName =>
      'اسم المشغّل المخزّن في ملف SIM أو eSIM. قد تخفيه بعض الأجهزة أو تتركه فارغًا.';

  @override
  String get glossaryDisplayName =>
      'الاسم الظاهر الذي يمنحه Android لهذه الشريحة، غالبًا اسم المشغّل أو تسمية مخصصة.';

  @override
  String get glossarySubscriptionId =>
      'المعرّف الرقمي الذي يمنحه Android لاشتراك SIM أو eSIM هذا. ليس رقم هاتف ولا ICCID.';

  @override
  String get glossarySimSlot =>
      'فهرس منفذ SIM المنطقي الذي يبلّغ عنه Android لهذا الاشتراك. لا يطابق بالضرورة درج SIM الفيزيائي.';

  @override
  String get glossarySimType =>
      'ما إذا كان Android يبلّغ أن هذا الاشتراك شريحة مدمجة (eSIM) أو شريحة فعلية. يتطلب هذا الحقل Android 9 أو أحدث.';

  @override
  String get glossaryMcc =>
      'رمز الدولة للجوال (MCC): رقم من ثلاثة أرقام يحدد دولة الشبكة الأصلية للشريحة.';

  @override
  String get glossaryMnc =>
      'رمز شبكة الجوال (MNC): أرقام تحدد المشغّل داخل الدولة.';

  @override
  String get glossaryCountryIso =>
      'رمز الدولة وفق ISO المرتبط بالشريحة أو التسجيل الحالي، مثل us أو gb.';

  @override
  String get glossaryRoaming =>
      'ما إذا كان الهاتف مسجّلًا حاليًا على شبكة خارج الشبكة الأصلية للشريحة.';

  @override
  String get glossarySimState =>
      'الحالة الحالية لبطاقة SIM، مثل جاهزة أو مطلوب PIN أو غير موجودة.';

  @override
  String get glossaryDataNetworkType =>
      'تقنية الشبكة الخلوية المستخدمة حاليًا للبيانات، مثل LTE أو 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'تقنية الشبكة الخلوية المستخدمة حاليًا للمكالمات الصوتية، مثل LTE أو 5G NR.';

  @override
  String get glossaryDataState =>
      'حالة اتصال بيانات الجوال الحالية، مثل متصلة أو جارٍ الاتصال أو غير متصلة.';

  @override
  String get glossarySignalLevel =>
      'مستوى قوة الإشارة العام الذي يقدّمه Android، عادةً من 0 (لا شيء) إلى 4 (قوية).';

  @override
  String get glossaryBluetoothSupported =>
      'ما إذا كان هذا الجهاز يملك عتاد Bluetooth ودعمه.';

  @override
  String get glossaryBluetoothEnabled => 'ما إذا كان راديو Bluetooth مشغّلًا.';

  @override
  String get glossaryDeviceName => 'الاسم الذي يبلّغ عنه جهاز Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'نوع راديو Bluetooth: كلاسيكي (BR/EDR) أو منخفض الطاقة (BLE) أو الوضع المزدوج (كلاهما).';

  @override
  String get glossaryProfile =>
      'ملف Bluetooth التعريفي الذي يستخدمه هذا الجهاز المتصل، ويصف نوع الخدمة التي يقدمها.';

  @override
  String get glossaryLocationServices =>
      'ما إذا كان مفتاح الموقع في نظام Android مشغّلًا.';

  @override
  String get glossaryGpsProvider =>
      'يستخدم مزوّد موقع GPS إشارات الأقمار الصناعية لتحديد موقع دقيق.';

  @override
  String get glossaryNetworkProvider =>
      'مزوّد موقع الشبكة مفعّل. يقدّر الموقع من إشارات Wi-Fi والخلوية.';

  @override
  String get glossaryPassiveProvider =>
      'يتلقى مزوّد الموقع السلبي تحديثات الموقع من تطبيقات أخرى دون طلب موقع خاص به.';

  @override
  String get glossaryEnabledProviders =>
      'مزوّدو الموقع الذين يسمح لهم Android حاليًا بتقديم معلومات الموقع.';

  @override
  String get glossaryProvider =>
      'مزوّد الموقع الذي أنتج هذا التحديد، مثل GPS أو الشبكة أو السلبي أو المدمج.';

  @override
  String get glossaryLatitude =>
      'خط العرض بالدرجات العشرية. القيم الموجبة شمال خط الاستواء والسالبة جنوبه.';

  @override
  String get glossaryLongitude =>
      'خط الطول بالدرجات العشرية. القيم الموجبة شرق خط غرينتش والسالبة غربه.';

  @override
  String get glossaryAccuracy =>
      'نصف قطر الدقة الأفقية المقدّر بالأمتار. القيم الأصغر أدق.';

  @override
  String get glossaryAltitude =>
      'الارتفاع فوق المجسم الإهليلجي المرجعي بالأمتار.';

  @override
  String get glossarySpeed => 'السرعة الأرضية بالمتر في الثانية.';

  @override
  String get glossaryBearing =>
      'اتجاه الحركة بالدرجات مع عقارب الساعة من الشمال، من 0 إلى 360.';

  @override
  String get glossaryFixTime => 'الوقت الذي سُجّل فيه تحديد الموقع.';

  @override
  String get glossarySatellitesVisible =>
      'عدد أقمار GNSS المرئية حاليًا للجهاز المستقبل.';

  @override
  String get glossarySatellitesUsed =>
      'عدد الأقمار المرئية المستخدمة لحساب آخر تحديد.';

  @override
  String get glossaryConstellations =>
      'أنظمة الملاحة بالأقمار الصناعية المساهمة في GNSS، مثل GPS وGLONASS وBeiDou وGalileo، مع أعداد الأقمار.';

  @override
  String get glossaryIpv4Address =>
      'عنوان IPv4 العام الذي أعاده ipify.org لاتصال الإنترنت لهذا الجهاز، إن توفّر.';

  @override
  String get glossaryIpv6Address =>
      'عنوان IPv6 العام الذي أعاده ipify.org، إن كان الاتصال يدعم IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi تقنية شبكة محلية لاسلكية تُستخدم للإنترنت والاتصالات المحلية.';

  @override
  String get glossaryTransportCellular =>
      'تستخدم الشبكة الخلوية شبكة راديو مشغّل جوال للمكالمات وبيانات الجوال.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet اتصال شبكة سلكي، غالبًا عبر USB-C أو قاعدة توصيل في الهواتف.';

  @override
  String get glossaryTransportVpn =>
      'VPN تعني الشبكة الخاصة الافتراضية. يوجّه Android الحركة عبر نفق آمن، وترى التطبيقات الـ VPN كالشبكة النشطة.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth تقنية لاسلكية قصيرة المدى. يمكن لـ Android استخدامها للوصول إلى الشبكة عبر مشاركة اتصال Bluetooth أو شبكة شخصية.';

  @override
  String get glossaryTransportWifiAware =>
      'يتيح Wi-Fi Aware للأجهزة القريبة التواصل مباشرة دون نقطة وصول.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) ناقل لاسلكي منخفض الطاقة يُستخدم في شبكات IoT الصغيرة.';

  @override
  String get glossaryTransportUsb =>
      'تنقل شبكة USB حركة الشبكة عبر كابل أو محول USB.';

  @override
  String get glossaryTransportSatellite =>
      'تستخدم الشبكة الفضائية رابط قمر صناعي للاتصال، غالبًا في المناطق النائية.';

  @override
  String get glossaryTransportThread =>
      'Thread بروتوكول شبكة شبكية منخفض الطاقة لأجهزة المنزل الذكي. يمكن لـ Android استخدامه كناقل IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'نطاق 2.4 GHz يصل أبعد ويمر عبر الجدران أفضل، لكنه أبطأ وأكثر ازدحامًا.';

  @override
  String get glossaryBand5Ghz =>
      'نطاق 5 GHz أسرع من 2.4 GHz مع تداخل أقل، لكن مداه أقصر.';

  @override
  String get glossaryBand6Ghz =>
      'نطاق 6 GHz تستخدمه Wi-Fi 6E وWi-Fi 7. يوفر طيفًا أوسع وازدحامًا أقل، مع مدى أقصر.';

  @override
  String get glossaryBand60Ghz =>
      'نطاق 60 GHz (WiGig) يوفر سرعات عالية جدًا على مسافات قصيرة جدًا.';

  @override
  String get glossaryStandardLegacy =>
      'معايير 802.11 القديمة قبل Wi-Fi 4. بطيئة وأصبحت متقادمة.';

  @override
  String get glossaryStandard11n =>
      '802.11n هو Wi-Fi 4. أدخل MIMO ويعمل على 2.4 GHz و5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac هو Wi-Fi 5. قدّم سرعات أعلى، أساسًا على نطاق 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax هو Wi-Fi 6 أو Wi-Fi 6E. يحسّن الكفاءة في الشبكات المزدحمة؛ و6E يضيف نطاق 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad هو WiGig على 60 GHz. سريع جدًا على مسافات قصيرة جدًا.';

  @override
  String get glossaryStandard11be =>
      '802.11be هو Wi-Fi 7. يوفر سرعات أعلى وزمن استجابة أقل باستخدام 2.4 و5 و6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'شبكة Wi-Fi المفتوحة بلا تشفير أو كلمة مرور، لذا قد تتمكن الأجهزة القريبة من مراقبة الحركة.';

  @override
  String get glossarySecurityWep =>
      'WEP معيار تشفير Wi-Fi قديم وغير آمن، ويُكسر بسهولة.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK يستخدم كلمة مرور مشتركة. WPA2 أقوى من WPA الأصلي.';

  @override
  String get glossarySecurityEap =>
      'يستخدم Wi-Fi للمؤسسات بروتوكول EAP مع خادم تسجيل دخول أو شهادة بدل كلمة مرور مشتركة واحدة.';

  @override
  String get glossarySecuritySae =>
      'يستخدم WPA3-Personal بروتوكول SAE لحماية كلمات المرور من التخمين دون اتصال.';

  @override
  String get glossarySecurityOwe =>
      'يشفّر Enhanced Open (OWE) الحركة على شبكة Wi-Fi مفتوحة دون اشتراط كلمة مرور مشتركة.';

  @override
  String get glossarySecurityOsen =>
      'OSEN نمط أمان في Hotspot 2.0 لشبكات Wi-Fi المفتوحة التابعة لمشغلي الجوال.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK معيار أمان صيني لشبكات WLAN يستخدم مفتاحًا مشتركًا مسبقًا.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert معيار أمان صيني لشبكات WLAN يستخدم الشهادات.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'يستخدم WPA3-Enterprise مصادقة EAP مع تشفير أقوى للشبكات المؤسسية.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192-bit نمط من WPA3-Enterprise بقوة تشفير 192 بت.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'تتيح إصدارات Wi-Fi Passpoint (Hotspot 2.0) 1 و2 التجوال الآمن التلقائي بين النقاط الساخنة المشاركة.';

  @override
  String get glossarySecurityPasspointR3 =>
      'يضيف Wi-Fi Passpoint الإصدار 3 ميزات أمان وخصوصية إضافية للتجوال التلقائي بين النقاط الساخنة.';

  @override
  String get glossarySecurityDpp =>
      'يقوم Wi-Fi Easy Connect (DPP) بإعداد أجهزة Wi-Fi بأمان عبر رمز QR أو NFC.';

  @override
  String get glossarySimTypeEsim =>
      'eSIM شريحة SIM مدمجة وقابلة لإعادة البرمجة داخل الجهاز. تُنزَّل ملفات المشغّل بدل تبديل بطاقة.';

  @override
  String get glossarySimTypePhysicalSim =>
      'SIM الفعلية بطاقة قابلة للإزالة تخزّن اشتراك المشغّل.';

  @override
  String get glossarySimStateAbsent => 'لم يُكتشف أي بطاقة SIM في ذلك المنفذ.';

  @override
  String get glossarySimStatePinRequired =>
      'الشريحة مقفلة وتحتاج إلى رمز PIN لفتحها.';

  @override
  String get glossarySimStatePukRequired =>
      'الشريحة مقفلة بعد محاولات PIN خاطئة كثيرة وتحتاج إلى رمز PUK من المشغّل.';

  @override
  String get glossarySimStateNetworkLocked =>
      'الشريحة مقفلة على شبكة مشغّل معين.';

  @override
  String get glossarySimStateReady => 'الشريحة جاهزة للاستخدام.';

  @override
  String get glossarySimStateNotReady =>
      'الشريحة موجودة لكنها غير جاهزة بعد، مثلًا أثناء التهيئة.';

  @override
  String get glossarySimStatePermDisabled =>
      'عطّل المشغّل أو النظام الشريحة نهائيًا.';

  @override
  String get glossarySimStateCardIoError =>
      'تعذّر على الهاتف التواصل مع بطاقة SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'بطاقة SIM مقيّدة بسياسة المشغّل.';

  @override
  String get glossaryDataStateDisconnected => 'لا يوجد اتصال بيانات جوال نشط.';

  @override
  String get glossaryDataStateConnecting => 'الهاتف ينشئ اتصال بيانات جوال.';

  @override
  String get glossaryDataStateConnected => 'اتصال بيانات الجوال نشط.';

  @override
  String get glossaryDataStateSuspended => 'اتصال بيانات الجوال معلّق مؤقتًا.';

  @override
  String get glossaryDataStateDisconnecting =>
      'الهاتف يقطع اتصال بيانات الجوال.';

  @override
  String get glossaryDataStateHandover =>
      'اتصال بيانات الجوال ينتقل بين تقنيات شبكة أو خلايا.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) معيار الجيل الخامس الخلوي، بسرعات أعلى وزمن استجابة أقل من 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) معيار الجيل الرابع الخلوي (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ تقنية بيانات 3G مطوّرة وأسرع من HSPA الأساسية.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) تقنية بيانات جوال 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) تضيف تنزيلات أسرع إلى شبكات UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) تضيف رفعًا أسرع إلى شبكات UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) معيار خلوي 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA معيار خلوي 3G يُستخدم أساسًا في الصين.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized الإصدار B) معيار بيانات CDMA 3G أسرع.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized الإصدار A) معيار بيانات CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized الإصدار 0) معيار بيانات CDMA 3G مبكر.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) تقنية CDMA/EVDO تتوافق مع LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN هو Interworking WLAN، يُستخدم لخدمات الجوال مثل مكالمات Wi-Fi عبر اتصال Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) معيار خلوي أقدم من الجيلين 2G/3G.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) تقنية بيانات 2.5G فوق GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) تقنية بيانات 2G مبكرة.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) معيار خلوي 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) تقنية راديو مقطري وخلوي أقدم.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT هو CDMA2000 1x، تقنية بيانات CDMA للجيلين 2.5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Classic (BR/EDR) يُستخدم لملفات الصوت والبيانات الأقدم.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) محسّن للأجهزة منخفضة الطاقة مثل المستشعرات والأجهزة القابلة للارتداء.';

  @override
  String get glossaryDeviceTypeDual =>
      'جهاز Bluetooth بالوضع المزدوج يدعم Bluetooth Classic وBluetooth Low Energy معًا.';

  @override
  String get glossaryProfileHeadset =>
      'ملف سماعة الرأس ينقل صوت السماعة وإشارات الميكروفون.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) يبث صوتًا ستيريو عالي الجودة إلى السماعات أو مكبرات الصوت.';

  @override
  String get glossaryProfileHealth =>
      'ملف الصحة تستخدمه الأجهزة الطبية العاملة بـ Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) بروتوكول تبادل البيانات لأجهزة Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'يعمل الجهاز كخادم GATT، فيوفّر بيانات Bluetooth Low Energy لجهاز آخر.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) تستخدمه لوحات المفاتيح والفئران وأذرع التحكم والأجهزة المشابهة.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) يتيح للسيارة أو جهاز آخر استخدام شريحة الهاتف للمكالمات.';

  @override
  String get glossaryConstellationGps =>
      'GPS هو نظام تحديد المواقع العالمي للولايات المتحدة.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS هو نظام الملاحة الروسي بالأقمار الصناعية.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou هو نظام الملاحة الصيني بالأقمار الصناعية.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo هو نظام الملاحة بالأقمار الصناعية للاتحاد الأوروبي.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS هو النظام الياباني Quasi-Zenith، ويحسّن تغطية GPS في اليابان ومنطقة آسيا والمحيط الهادئ.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (نظام تعزيز قائم على الأقمار الصناعية) يحسّن دقة تحديد المواقع باستخدام أقمار ثابتة بالنسبة للأرض.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC هو نظام الملاحة الإقليمي الهندي بالأقمار الصناعية (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'نظام ملاحة آخر بالأقمار الصناعية غير مدرج بشكل منفصل.';

  @override
  String get glossaryUnknown =>
      'لم يتمكن Android من تحديد هذه القيمة أو لا يتعرّف على القيمة المبلّغ عنها.';

  @override
  String get glossaryFusedProvider =>
      'يجمع مزوّد الموقع المدمج إشارات GPS وWi-Fi والخلوية والمستشعرات لتقدير الموقع بكفاءة.';

  @override
  String get glossaryAndroidVersion =>
      'إصدار Android الذي يبلّغ عنه هذا الجهاز. الإصدارات الأحدث تكشف بيانات أكثر، لكن قواعد الأذونات والمصنّعين تبقى متفاوتة.';

  @override
  String get glossaryApiLevel =>
      'مستوى API الرقمي في Android؛ مثلًا 24 يعني Android 7.0 و35 يعني Android 15.';

  @override
  String get glossarySecurityPatch =>
      'تاريخ تحديث الأمان في Android. تحديث قديم قد يفسّر سلوكًا مقيّدًا أو مختلفًا.';

  @override
  String get glossaryWifiHardware =>
      'ما إذا كان هذا الجهاز يملك عتاد Wi-Fi. عند «لا» تبقى صفوف Wi-Fi «غير متاح».';

  @override
  String get glossaryTelephonyHardware =>
      'ما إذا كان هذا الجهاز يملك عتاد شبكة خلوية. عند «لا» تبقى صفوف SIM وبيانات الجوال «غير متاح».';

  @override
  String get glossaryBluetoothHardware =>
      'ما إذا كان هذا الجهاز يملك عتاد Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'ما إذا كان هذا الجهاز يملك عتاد GPS (التحديد عبر الأقمار الصناعية).';

  @override
  String get glossaryEsimCapable =>
      'ما إذا كان هذا الجهاز يملك شريحة eSIM مفعّلة. يتطلب الفحص Android 9 أو أحدث، ولا يقرأ EID أو معرّف ملف تعريف.';

  @override
  String get glossaryDownstreamBandwidth =>
      'عرض النطاق التقديري للتنزيل الذي يقدّره Android لهذه الشبكة بالكيلوبت في الثانية. إنه تقدير وليس اختبار سرعة.';

  @override
  String get glossaryUpstreamBandwidth =>
      'عرض النطاق التقديري للرفع الذي يقدّره Android لهذه الشبكة بالكيلوبت في الثانية. إنه تقدير وليس اختبار سرعة.';

  @override
  String get glossaryAverageCn0 =>
      'متوسط كثافة الحامل إلى الضوضاء (C/N0) للأقمار المرئية، بوحدة dB-Hz. القيم الأعلى تعني إشارة أنقى.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'متوسط C/N0 لكل نظام أقمار صناعية. القيم الأعلى تعني إشارة أنقى لذلك النظام.';

  @override
  String get glossaryMockLocation =>
      'ما إذا كان هذا الموقع قد جاء من تطبيق موقع وهمي بدل عتاد حقيقي. المواقع الوهمية مفيدة للاختبار لكنها ليست موقعًا حقيقيًا.';
}
