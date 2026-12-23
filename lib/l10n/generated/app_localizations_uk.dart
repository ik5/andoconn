// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Останнє оновлення: $time';
  }

  @override
  String get loadFailed => 'Не вдалося прочитати відомості про пристрій.';

  @override
  String get notAvailable => 'Недоступно';

  @override
  String get yes => 'Так';

  @override
  String get no => 'Ні';

  @override
  String get grantPermission => 'Надати дозвіл';

  @override
  String get openAppSettings => 'Відкрити налаштування';

  @override
  String get refreshAction => 'Оновити';

  @override
  String get overviewTitle => 'Огляд';

  @override
  String get addressesTitle => 'Інтерфейси, IP і DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Стільникова мережа та SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Місцеположення та GPS';

  @override
  String get externalIpTitle => 'Зовнішній IP';

  @override
  String get airplaneModeLabel => 'Режим польоту';

  @override
  String get dataSaverLabel => 'Економія трафіку';

  @override
  String get defaultNetworkLabel => 'Мережа за замовчуванням';

  @override
  String get defaultDataSubscriptionLabel =>
      'Підписка на дані за замовчуванням';

  @override
  String get defaultDataSimLabel => 'SIM для даних за замовчуванням';

  @override
  String get androidVersionLabel => 'Версія Android';

  @override
  String get apiLevelLabel => 'Рівень API';

  @override
  String get securityPatchLabel => 'Патч безпеки';

  @override
  String get deviceFeaturesGroupTitle => 'Можливості пристрою';

  @override
  String get wifiHardwareLabel => 'Обладнання Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Обладнання стільникового зв\'язку';

  @override
  String get bluetoothHardwareLabel => 'Обладнання Bluetooth';

  @override
  String get gpsHardwareLabel => 'Обладнання GPS';

  @override
  String get esimCapableLabel => 'Підтримка eSIM';

  @override
  String get noActiveNetwork => 'Немає активної мережі';

  @override
  String subscriptionIdValue(int id) {
    return 'Підписка $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Слот SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Активна мережа $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Пристрій $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Мережа за замовчуванням';

  @override
  String get networkInterfacesGroupTitle => 'Мережеві інтерфейси';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Мережеві інтерфейси ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Неактивні мережеві інтерфейси ($count)';
  }

  @override
  String get transportsLabel => 'Типи транспорту';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Стільникова';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'WAN з низьким енергоспоживанням';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Супутник';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Доступ до інтернету';

  @override
  String get validatedCapabilityLabel => 'Інтернет перевірено';

  @override
  String get captivePortalLabel => 'Captive-портал';

  @override
  String get meteredLabel => 'Лімітована мережа';

  @override
  String get interfaceNameLabel => 'Інтерфейс';

  @override
  String get linkAddressesLabel => 'Локальні адреси';

  @override
  String get routesLabel => 'Маршрути';

  @override
  String get dnsServersLabel => 'DNS-сервери';

  @override
  String get searchDomainsLabel => 'Домени пошуку';

  @override
  String get privateDnsLabel => 'Приватний DNS активний';

  @override
  String get privateDnsHostnameLabel => 'Ім\'я хоста приватного DNS';

  @override
  String get httpProxyLabel => 'HTTP-проксі';

  @override
  String get downstreamBandwidthLabel => 'Пропускна здатність вхідна (кбіт/с)';

  @override
  String get upstreamBandwidthLabel => 'Пропускна здатність вихідна (кбіт/с)';

  @override
  String get interfaceUpLabel => 'Активний';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Адреси';

  @override
  String get noInterfaces => 'Немає доступних інтерфейсів';

  @override
  String get wifiEnabledLabel => 'Wi-Fi увімкнено';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Рівень сигналу (дБм)';

  @override
  String get linkSpeedLabel => 'Швидкість з\'єднання (Мбіт/с)';

  @override
  String get receiveLinkSpeedLabel => 'Швидкість приймання (Мбіт/с)';

  @override
  String get transmitLinkSpeedLabel => 'Швидкість передавання (Мбіт/с)';

  @override
  String get frequencyLabel => 'Частота (МГц)';

  @override
  String get channelLabel => 'Канал';

  @override
  String get bandLabel => 'Діапазон';

  @override
  String get wifiStandardLabel => 'Стандарт Wi-Fi';

  @override
  String get securityTypeLabel => 'Безпека';

  @override
  String get wifiBand24Ghz => '2,4 ГГц';

  @override
  String get wifiBand5Ghz => '5 ГГц';

  @override
  String get wifiBand6Ghz => '6 ГГц';

  @override
  String get wifiBand60Ghz => '60 ГГц';

  @override
  String get wifiStandardLegacy => '802.11 (застарілий)';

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
  String get wifiSecurityOpen => 'Відкрита';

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
      'Для читання відомостей про з\'єднання Wi-Fi потрібен дозвіл на місцеположення.';

  @override
  String get wifiLocationServicesMessage =>
      'Служби геолокації вимкнено; Android може приховувати назву мережі.';

  @override
  String get wifiPreciseLocationMessage =>
      'Для назви мережі Wi-Fi потрібен дозвіл на точне місцеположення.';

  @override
  String get cellularDataEnabledLabel => 'Мобільні дані ввімкнено';

  @override
  String get carrierNameLabel => 'Оператор';

  @override
  String get displayNameLabel => 'Відображувана назва';

  @override
  String get subscriptionIdLabel => 'ID підписки';

  @override
  String get simSlotLabel => 'Слот SIM';

  @override
  String get simTypeLabel => 'Тип SIM';

  @override
  String get mobileCountryCodeLabel => 'Код країни мобільного зв\'язку (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Код мережі мобільного зв\'язку (MNC)';

  @override
  String get countryIsoLabel => 'Код країни';

  @override
  String get roamingLabel => 'Роумінг';

  @override
  String get simStateLabel => 'Стан SIM';

  @override
  String get dataNetworkTypeLabel => 'Тип мережі даних';

  @override
  String get voiceNetworkTypeLabel => 'Тип голосової мережі';

  @override
  String get dataStateLabel => 'Стан даних';

  @override
  String get signalLevelLabel => 'Рівень сигналу';

  @override
  String get signalDbmLabel => 'Рівень сигналу (дБм)';

  @override
  String get signalStrengthsGroupTitle => 'Рівні сигналу';

  @override
  String get noSims => 'Немає відомостей про SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'Фізична SIM';

  @override
  String get simStateAbsent => 'Відсутня';

  @override
  String get simStatePinRequired => 'Потрібен PIN';

  @override
  String get simStatePukRequired => 'Потрібен PUK';

  @override
  String get simStateNetworkLocked => 'Заблокована під мережу';

  @override
  String get simStateReady => 'Готова';

  @override
  String get simStateNotReady => 'Не готова';

  @override
  String get simStatePermDisabled => 'Вимкнена назавжди';

  @override
  String get simStateCardIoError => 'Помилка вводу-виводу картки';

  @override
  String get simStateCardRestricted => 'Картку обмежено';

  @override
  String get simStateUnknown => 'Невідомо';

  @override
  String get dataStateDisconnected => 'Від\'єднано';

  @override
  String get dataStateConnecting => 'Підключення';

  @override
  String get dataStateConnected => 'Підключено';

  @override
  String get dataStateSuspended => 'Призупинено';

  @override
  String get dataStateDisconnecting => 'Від\'єднання';

  @override
  String get dataStateHandoverInProgress => 'Виконується перемикання';

  @override
  String get dataStateUnknown => 'Невідомо';

  @override
  String get phonePermissionRationale =>
      'Для відомостей про SIM і стільникову мережу потрібен дозвіл на стан телефону.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth підтримується';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth увімкнено';

  @override
  String get bondedDevicesGroupTitle => 'Сполучені пристрої';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Сполучені пристрої ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Підключені пристрої';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Підключені пристрої ($count)';
  }

  @override
  String get deviceNameLabel => 'Ім\'я';

  @override
  String get deviceTypeLabel => 'Тип';

  @override
  String get profileLabel => 'Профіль';

  @override
  String get noBondedDevices => 'Немає сполучених пристроїв';

  @override
  String get noConnectedDevices => 'Немає підключених пристроїв';

  @override
  String get bluetoothDeviceTypeClassic => 'Класичний';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Подвійний режим';

  @override
  String get bluetoothDeviceTypeUnknown => 'Невідомо';

  @override
  String get bluetoothProfileHeadset => 'Гарнітура';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Здоров\'я';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'GATT-сервер';

  @override
  String get bluetoothProfileHidDevice => 'Пристрій HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'Для відомостей Bluetooth потрібен дозвіл на пристрої поблизу.';

  @override
  String get locationServicesLabel => 'Служби геолокації';

  @override
  String get gpsProviderLabel => 'Постачальник GPS';

  @override
  String get networkProviderLabel => 'Мережевий постачальник';

  @override
  String get passiveProviderLabel => 'Пасивний постачальник';

  @override
  String get fusedProviderLabel => 'Об\'єднаний постачальник';

  @override
  String get providersLabel => 'Увімкнені постачальники';

  @override
  String get locationFixGroupTitle => 'Останні відомі місцеположення';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Останні відомі місцеположення ($count)';
  }

  @override
  String get providerLabel => 'Постачальник';

  @override
  String get latitudeLabel => 'Широта';

  @override
  String get longitudeLabel => 'Довгота';

  @override
  String get accuracyLabel => 'Точність (м)';

  @override
  String get altitudeLabel => 'Висота (м)';

  @override
  String get speedLabel => 'Швидкість (м/с)';

  @override
  String get bearingLabel => 'Напрямок (°)';

  @override
  String get fixTimeLabel => 'Час визначення';

  @override
  String get mockLocationLabel => 'Імітоване місцеположення';

  @override
  String get noLocationFixes => 'Місцеположення недоступне';

  @override
  String get gnssGroupTitle => 'GNSS / супутники';

  @override
  String get satellitesVisibleLabel => 'Видимі супутники';

  @override
  String get satellitesUsedLabel => 'Використано у визначенні';

  @override
  String get constellationsLabel => 'Сузір\'я';

  @override
  String get averageCn0Label => 'Середній сигнал (C/N0 дБ-Гц)';

  @override
  String get constellationAverageCn0Label =>
      'Сигнал за сузір\'ями (C/N0 дБ-Гц)';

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
  String get constellationUnknown => 'Невідоме';

  @override
  String get constellationOther => 'Інше';

  @override
  String get locationPermissionRationale =>
      'Для відомостей про місцеположення пристрою потрібен дозвіл на місцеположення.';

  @override
  String get preciseLocationRationale =>
      'Для відомостей про супутники GNSS потрібен дозвіл на точне місцеположення.';

  @override
  String get externalIpDescription =>
      'Зовнішній IP не зчитується автоматично. Натисніть кнопку, щоб запитати в ipify.org публічні адреси IPv4 та IPv6. ipify.org побачить вашу IP-адресу.';

  @override
  String get externalIpProviderNote =>
      'Служба: ipify.org (HTTPS, лише за запитом)';

  @override
  String get checkExternalIpButton => 'Перевірити зовнішній IP';

  @override
  String get checkingExternalIp => 'Перевірка зовнішнього IP…';

  @override
  String get ipv4AddressLabel => 'Адреса IPv4';

  @override
  String get ipv6AddressLabel => 'Адреса IPv6';

  @override
  String get externalIpNotChecked => 'Ще не перевірено';

  @override
  String get externalIpLookupFailed => 'Запит не вдався';

  @override
  String get externalIpNoIpv6 =>
      'Недоступно — немає з\'єднання IPv6 або запит не вдався';

  @override
  String get appearanceTitle => 'Вигляд';

  @override
  String get themeSystem => 'Як у системі';

  @override
  String get themeLight => 'Світла';

  @override
  String get themeDark => 'Темна';

  @override
  String get languageTitle => 'Мова';

  @override
  String get languageDirectionNote =>
      'Мови з письмом справа наліво змінюють напрямок інтерфейсу.';

  @override
  String versionValue(String version) {
    return 'Версія $version';
  }

  @override
  String get close => 'Закрити';

  @override
  String get glossaryAirplaneMode =>
      'Режим польоту вимикає радіомодулі Wi-Fi, стільникового зв\'язку та Bluetooth, тому телефон не може підключатися до мереж, доки режим не вимкнено.';

  @override
  String get glossaryDataSaver =>
      'Економія трафіку Android обмежує фонове використання мобільних даних застосунками, якщо їм не дозволено необмежений доступ.';

  @override
  String get glossaryDefaultNetwork =>
      'Мережа, якій Android наразі надає перевагу для інтернет-трафіку, наприклад Wi-Fi або мобільні дані. Значення перелічує типи транспорту.';

  @override
  String get glossaryDefaultDataSubscription =>
      'ID підписки, яку Android використовує для мобільних даних за замовчуванням, зазвичай вибрана SIM або eSIM.';

  @override
  String get glossaryDefaultDataSim =>
      'Визначає SIM або eSIM, яку Android використовує для мобільних даних за замовчуванням. В Огляді показано назву цієї SIM; тут — чи є ця підписка основною.';

  @override
  String get glossaryTransports =>
      'Типи мережевих з\'єднань, які використовує ця мережа, наприклад Wi-Fi, стільниковий зв\'язок, Ethernet, VPN або Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Чи вважає Android, що ця мережа має доступ до інтернету.';

  @override
  String get glossaryValidatedInternet =>
      'Чи Android успішно перевірив, що ця мережа справді має робочий доступ до інтернету.';

  @override
  String get glossaryCaptivePortal =>
      'Чи ця мережа розташована за captive-порталом, наприклад сторінкою входу в готелі чи кафе.';

  @override
  String get glossaryMetered =>
      'Чи вважається ця мережа лімітованою, тобто чи може трафік витрачати ліміт або коштувати грошей.';

  @override
  String get glossaryInterfaceName =>
      'Системний мережевий інтерфейс, який використовується для цього з\'єднання, наприклад wlan0 для Wi-Fi або rmnet0 для стільникового зв\'язку.';

  @override
  String get glossaryLocalAddresses =>
      'IP-адреси та довжини префіксів, призначені пристрою в цій мережі, у нотації CIDR, наприклад 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Записи таблиці маршрутизації цієї мережі. Кожен рядок показує призначення, шлюз, через який ідуть пакети (позначений стрілкою), і вихідний інтерфейс у квадратних дужках.';

  @override
  String get glossaryDnsServers =>
      'Сервери системи доменних імен (DNS), які перетворюють імена хостів на IP-адреси.';

  @override
  String get glossarySearchDomains =>
      'Доменні суфікси, які Android додає під час використання короткого імені хоста в цій мережі.';

  @override
  String get glossaryPrivateDnsActive =>
      'Чи активний приватний DNS Android (DNS через TLS) для цієї мережі.';

  @override
  String get glossaryPrivateDnsHostname =>
      'Ім\'я хоста сервера приватного DNS, якщо Android його використовує.';

  @override
  String get glossaryHttpProxy =>
      'HTTP-проксі, який Android використовує для цієї мережі, якщо він є. Пряме з\'єднання показується як «Недоступно».';

  @override
  String get glossaryInterfaceUp =>
      'Чи мережевий інтерфейс активний і здатний передавати трафік.';

  @override
  String get glossaryMtu =>
      'Максимальний блок передавання (MTU): найбільший розмір IP-пакета, який інтерфейс може надіслати без фрагментації, у байтах.';

  @override
  String get glossaryInterfaceAddresses =>
      'IP-адреси, наразі призначені цьому мережевому інтерфейсу.';

  @override
  String get glossaryWifiEnabled => 'Чи радіомодуль Wi-Fi увімкнено.';

  @override
  String get glossarySsid =>
      'SSID — це назва мережі Wi-Fi. Android може приховувати її без дозволу на місцеположення або коли служби геолокації вимкнено.';

  @override
  String get glossaryWifiSignalStrength =>
      'Рівень сигналу в дБм (децибели відносно одного мілівата). Значення ближче до 0 сильніші; наприклад, −40 дБм сильніше за −80 дБм.';

  @override
  String get glossaryLinkSpeed =>
      'Поточна швидкість каналу Wi-Fi між телефоном і точкою доступу в мегабітах за секунду.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'Поточна швидкість приймання (завантаження) каналу Wi-Fi у мегабітах за секунду.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'Поточна швидкість передавання (надсилання) каналу Wi-Fi у мегабітах за секунду.';

  @override
  String get glossaryFrequency =>
      'Центральна частота каналу Wi-Fi в мегагерцах (МГц).';

  @override
  String get glossaryChannel =>
      'Номер каналу Wi-Fi у межах його діапазону частот.';

  @override
  String get glossaryBand =>
      'Використовуваний діапазон частот Wi-Fi, наприклад 2,4 ГГц, 5 ГГц, 6 ГГц або 60 ГГц.';

  @override
  String get glossaryWifiStandard =>
      'Покоління Wi-Fi або стандарт IEEE 802.11, який використовує з\'єднання, наприклад Wi-Fi 5 (802.11ac) або Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'Протокол безпеки, що захищає з\'єднання Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Чи ввімкнено мобільні дані для основної підписки на дані.';

  @override
  String get glossaryCarrierName =>
      'Назва оператора, збережена в профілі SIM або eSIM. Деякі пристрої можуть її приховувати або залишати порожньою.';

  @override
  String get glossaryDisplayName =>
      'Видима назва, яку Android призначає цій SIM або eSIM, часто назва оператора або власна мітка.';

  @override
  String get glossarySubscriptionId =>
      'Числовий ідентифікатор підписки SIM або eSIM в Android. Це не номер телефону і не ICCID.';

  @override
  String get glossarySimSlot =>
      'Логічний індекс слота SIM, який Android повідомляє для цієї підписки. Він не обов\'язково збігається з фізичним лотком SIM.';

  @override
  String get glossarySimType =>
      'Чи Android повідомляє, що ця підписка є вбудованою SIM (eSIM) або фізичною SIM. Поле доступне на Android 9 і новіших.';

  @override
  String get glossaryMcc =>
      'Код країни мобільного зв\'язку (MCC): тризначний номер, що визначає країну домашньої мережі SIM.';

  @override
  String get glossaryMnc =>
      'Код мережі мобільного зв\'язку (MNC): цифри, що визначають оператора в межах країни.';

  @override
  String get glossaryCountryIso =>
      'Код країни ISO, пов\'язаний із SIM або поточною реєстрацією, наприклад us або gb.';

  @override
  String get glossaryRoaming =>
      'Чи телефон наразі зареєстрований у мережі за межами домашньої мережі SIM.';

  @override
  String get glossarySimState =>
      'Поточний стан SIM-картки, наприклад «Готова», «Потрібен PIN» або «Відсутня».';

  @override
  String get glossaryDataNetworkType =>
      'Технологія мобільної мережі, яка зараз використовується для даних, наприклад LTE або 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'Технологія мобільної мережі, яка зараз використовується для голосових викликів, наприклад LTE або 5G NR.';

  @override
  String get glossaryDataState =>
      'Поточний стан з\'єднання мобільних даних, наприклад «Підключено», «Підключення» або «Від\'єднано».';

  @override
  String get glossarySignalLevel =>
      'Загальний рівень сигналу за даними Android, зазвичай від 0 (немає) до 4 (сильний).';

  @override
  String get glossaryBluetoothSupported =>
      'Чи має пристрій обладнання та підтримку Bluetooth.';

  @override
  String get glossaryBluetoothEnabled => 'Чи радіомодуль Bluetooth увімкнено.';

  @override
  String get glossaryDeviceName => 'Назва, яку повідомляє Bluetooth-пристрій.';

  @override
  String get glossaryDeviceType =>
      'Тип радіомодуля Bluetooth: класичний (BR/EDR), Low Energy (BLE) або подвійний режим (обидва).';

  @override
  String get glossaryProfile =>
      'Профіль Bluetooth, який використовує цей підключений пристрій; описує тип послуги, яку він надає.';

  @override
  String get glossaryLocationServices =>
      'Чи ввімкнено системний перемикач геолокації Android.';

  @override
  String get glossaryGpsProvider =>
      'Постачальник геолокації GPS використовує супутникові сигнали для точної позиції.';

  @override
  String get glossaryNetworkProvider =>
      'Мережевий постачальник геолокації ввімкнено. Він оцінює позицію за сигналами Wi-Fi та стільникового зв\'язку.';

  @override
  String get glossaryPassiveProvider =>
      'Пасивний постачальник геолокації отримує оновлення місцеположення від інших застосунків, не запитуючи власні.';

  @override
  String get glossaryEnabledProviders =>
      'Постачальники геолокації, яким Android наразі дозволяє надавати відомості про місцеположення.';

  @override
  String get glossaryProvider =>
      'Постачальник геолокації, який визначив цю позицію, наприклад GPS, мережа, пасивний або об\'єднаний.';

  @override
  String get glossaryLatitude =>
      'Широта в десяткових градусах. Додатні значення — на північ від екватора, від\'ємні — на південь.';

  @override
  String get glossaryLongitude =>
      'Довгота в десяткових градусах. Додатні значення — на схід від нульового меридіана, від\'ємні — на захід.';

  @override
  String get glossaryAccuracy =>
      'Оцінений радіус горизонтальної точності в метрах. Менші значення точніші.';

  @override
  String get glossaryAltitude => 'Висота над опорним еліпсоїдом у метрах.';

  @override
  String get glossarySpeed => 'Швидкість відносно землі в метрах за секунду.';

  @override
  String get glossaryBearing =>
      'Напрямок руху в градусах за годинниковою стрілкою від півночі, від 0 до 360.';

  @override
  String get glossaryFixTime => 'Час, коли було зафіксовано місцеположення.';

  @override
  String get glossarySatellitesVisible =>
      'Кількість супутників GNSS, видимих приймачу наразі.';

  @override
  String get glossarySatellitesUsed =>
      'Кількість видимих супутників GNSS, використаних для обчислення останнього визначення.';

  @override
  String get glossaryConstellations =>
      'Супутникові навігаційні системи, що входять до GNSS, наприклад GPS, GLONASS, BeiDou і Galileo, з кількістю супутників.';

  @override
  String get glossaryIpv4Address =>
      'Публічна адреса IPv4, повернута ipify.org для інтернет-з\'єднання пристрою, якщо доступна.';

  @override
  String get glossaryIpv6Address =>
      'Публічна адреса IPv6, повернута ipify.org, якщо з\'єднання підтримує IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi — бездротова локальна мережа, що використовується для інтернету та локальних з\'єднань.';

  @override
  String get glossaryTransportCellular =>
      'Стільниковий зв\'язок використовує радіомережу мобільного оператора для дзвінків і мобільних даних.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet — дротове мережеве з\'єднання, часто через USB-C або док-станцію на телефонах.';

  @override
  String get glossaryTransportVpn =>
      'VPN означає віртуальну приватну мережу. Android спрямовує трафік через захищений тунель, і застосунки бачать VPN як активну мережу.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth — бездротова технологія малого радіуса дії. Android може використовувати її для доступу до мережі через Bluetooth-модем або персональну мережу.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware дозволяє близьким пристроям спілкуватися напряму без точки доступу.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) — бездротовий транспорт із низьким енергоспоживанням для невеликих мереж IoT.';

  @override
  String get glossaryTransportUsb =>
      'USB-мережа передає мережевий трафік через USB-кабель або адаптер.';

  @override
  String get glossaryTransportSatellite =>
      'Супутникова мережа використовує супутниковий канал для зв\'язку, часто у віддалених районах.';

  @override
  String get glossaryTransportThread =>
      'Thread — комірковий протокол із низьким енергоспоживанням для пристроїв розумного дому. Android може використовувати його як транспорт IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'Діапазон 2,4 ГГц проходить далі й краще крізь стіни, але він повільніший і більш перевантажений.';

  @override
  String get glossaryBand5Ghz =>
      'Діапазон 5 ГГц швидший за 2,4 ГГц і має менше перешкод, але меншу дальність.';

  @override
  String get glossaryBand6Ghz =>
      'Діапазон 6 ГГц використовують Wi-Fi 6E і Wi-Fi 7. Він дає більше спектра й менше перевантаження, але меншу дальність.';

  @override
  String get glossaryBand60Ghz =>
      'Діапазон 60 ГГц (WiGig) забезпечує дуже високі швидкості на дуже коротких відстанях.';

  @override
  String get glossaryStandardLegacy =>
      'Старі стандарти 802.11 до Wi-Fi 4. Вони повільні й тепер застарілі.';

  @override
  String get glossaryStandard11n =>
      '802.11n — це Wi-Fi 4. Він запровадив MIMO і працює в діапазонах 2,4 і 5 ГГц.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac — це Wi-Fi 5. Він приніс вищі швидкості, переважно в діапазоні 5 ГГц.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax — це Wi-Fi 6 або Wi-Fi 6E. Він підвищує ефективність у перевантажених мережах; 6E додає діапазон 6 ГГц.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad — це WiGig на 60 ГГц. Він дуже швидкий на дуже коротких відстанях.';

  @override
  String get glossaryStandard11be =>
      '802.11be — це Wi-Fi 7. Він забезпечує вищі швидкості та меншу затримку в діапазонах 2,4, 5 і 6 ГГц.';

  @override
  String get glossarySecurityOpen =>
      'Відкрита мережа Wi-Fi не має шифрування й пароля, тож сусідні пристрої потенційно можуть спостерігати за трафіком.';

  @override
  String get glossarySecurityWep =>
      'WEP — застарілий і небезпечний стандарт шифрування Wi-Fi, який легко зламати.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK використовує спільний пароль. WPA2 надійніший за оригінальний WPA.';

  @override
  String get glossarySecurityEap =>
      'Корпоративний Wi-Fi використовує EAP (розширюваний протокол автентифікації) із сервером входу або сертифікатом замість одного спільного пароля.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal використовує SAE (одночасна автентифікація рівних) для захисту паролів від офлайн-підбору.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) шифрує трафік у відкритій мережі Wi-Fi, не вимагаючи спільного пароля.';

  @override
  String get glossarySecurityOsen =>
      'OSEN — режим безпеки Hotspot 2.0 для відкритих мереж Wi-Fi мобільних операторів.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK — китайський стандарт безпеки WLAN зі спільним ключем.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert — китайський стандарт безпеки WLAN із сертифікатами.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise використовує автентифікацію EAP із стійкішою криптографією для корпоративних мереж.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192-bit — режим WPA3-Enterprise із криптостійкістю 192 біти.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) версій 1 і 2 забезпечують автоматичний безпечний роумінг між хотспотами-учасниками.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint версії 3 додає функції безпеки й приватності для автоматичного роумінгу між хотспотами.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, протокол надання пристроїв) безпечно налаштовує Wi-Fi-пристрої за допомогою QR-коду або NFC.';

  @override
  String get glossarySimTypeEsim =>
      'eSIM — вбудована перепрограмована мікросхема SIM. Профілі оператора завантажуються замість заміни картки.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Фізична SIM — знімна картка, що зберігає підписку оператора.';

  @override
  String get glossarySimStateAbsent => 'У цьому слоті не виявлено SIM-картку.';

  @override
  String get glossarySimStatePinRequired =>
      'SIM заблокована і потребує PIN-коду для розблокування.';

  @override
  String get glossarySimStatePukRequired =>
      'SIM заблокована після надто багатьох неправильних спроб PIN і потребує PUK-коду оператора.';

  @override
  String get glossarySimStateNetworkLocked =>
      'SIM заблокована під конкретну мережу оператора.';

  @override
  String get glossarySimStateReady => 'SIM готова до використання.';

  @override
  String get glossarySimStateNotReady =>
      'SIM присутня, але ще не готова, наприклад ініціалізується.';

  @override
  String get glossarySimStatePermDisabled =>
      'SIM остаточно вимкнена оператором або системою.';

  @override
  String get glossarySimStateCardIoError =>
      'Телефон не зміг зв\'язатися з SIM-карткою.';

  @override
  String get glossarySimStateCardRestricted =>
      'SIM обмежена політикою оператора.';

  @override
  String get glossaryDataStateDisconnected =>
      'Немає активного з\'єднання мобільних даних.';

  @override
  String get glossaryDataStateConnecting =>
      'Телефон встановлює з\'єднання мобільних даних.';

  @override
  String get glossaryDataStateConnected =>
      'З\'єднання мобільних даних активне.';

  @override
  String get glossaryDataStateSuspended =>
      'З\'єднання мобільних даних тимчасово призупинено.';

  @override
  String get glossaryDataStateDisconnecting =>
      'Телефон завершує з\'єднання мобільних даних.';

  @override
  String get glossaryDataStateHandover =>
      'З\'єднання мобільних даних перемикається між технологіями мережі або стільниками.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) — стандарт стільникового зв\'язку п\'ятого покоління з вищими швидкостями та меншою затримкою, ніж 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) — стандарт стільникового зв\'язку четвертого покоління (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ — удосконалена технологія передавання даних 3G, швидша за базову HSPA.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) — технологія мобільного передавання даних 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) додає швидше завантаження до мереж UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) додає швидше надсилання до мереж UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) — стандарт стільникового зв\'язку 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA — стандарт стільникового зв\'язку 3G, що використовується переважно в Китаї.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized ревізія B) — швидший стандарт передавання даних CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized ревізія A) — стандарт передавання даних CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized ревізія 0) — ранній стандарт передавання даних CDMA 3G.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) — технологія CDMA/EVDO, що взаємодіє з LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN — Interworking WLAN, використовується для стільникових послуг, наприклад Wi-Fi-дзвінків через Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) — старіший стандарт стільникового зв\'язку 2G/3G.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) — технологія передавання даних 2,5G поверх GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) — рання технологія передавання даних 2G.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) — стандарт стільникового зв\'язку 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) — застаріла технологія транкінгового радіозв\'язку та стільникового зв\'язку.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT — це CDMA2000 1x, технологія передавання даних CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Classic (BR/EDR) використовується для старіших аудіо- та даних-профілів.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) оптимізовано для пристроїв із низьким енергоспоживанням, наприклад датчиків і носимих пристроїв.';

  @override
  String get glossaryDeviceTypeDual =>
      'Bluetooth-пристрій із подвійним режимом підтримує і Bluetooth Classic, і Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'Профіль гарнітури передає звук гарнітури та сигнал мікрофона.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) передає стереозвук високої якості на навушники або колонки.';

  @override
  String get glossaryProfileHealth =>
      'Профіль Health використовується медичними Bluetooth-пристроями.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) — протокол обміну даними для пристроїв Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'Пристрій виступає як GATT-сервер, надаючи дані Bluetooth Low Energy іншому пристрою.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) використовується клавіатурами, мишами, ігровими контролерами та подібними пристроями.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) дозволяє автомобілю або іншому пристрою використовувати SIM телефона для дзвінків.';

  @override
  String get glossaryConstellationGps =>
      'GPS — Глобальна система позиціонування США.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS — російська супутникова навігаційна система.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou — китайська супутникова навігаційна система.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo — супутникова навігаційна система Європейського Союзу.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS — японська квазізенітна супутникова система, що покращує покриття GPS у Японії та Азійсько-Тихоокеанському регіоні.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (супутникова система функціонального доповнення) підвищує точність позиціонування за допомогою геостаціонарних супутників.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC — регіональна супутникова навігаційна система Індії (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Інше супутникове навігаційне сузір\'я, не вказане окремо.';

  @override
  String get glossaryUnknown =>
      'Android не зміг визначити це значення або не розпізнає передане значення.';

  @override
  String get glossaryFusedProvider =>
      'Об\'єднаний постачальник геолокації поєднує сигнали GPS, Wi-Fi, стільникового зв\'язку та датчиків для ефективної оцінки позиції.';

  @override
  String get glossaryAndroidVersion =>
      'Версія Android, яку повідомляє пристрій. Новіші версії дають більше даних, але правила дозволів і виробників усе ще різняться.';

  @override
  String get glossaryApiLevel =>
      'Числовий рівень API Android; наприклад, 24 означає Android 7.0, а 35 — Android 15.';

  @override
  String get glossarySecurityPatch =>
      'Дата патча безпеки Android. Старий патч може пояснювати обмежену або змінену поведінку.';

  @override
  String get glossaryWifiHardware =>
      'Чи має пристрій обладнання Wi-Fi. Якщо «Ні», рядки Wi-Fi залишаються «Недоступно».';

  @override
  String get glossaryTelephonyHardware =>
      'Чи має пристрій обладнання стільникового зв\'язку. Якщо «Ні», рядки SIM і мобільних даних залишаються «Недоступно».';

  @override
  String get glossaryBluetoothHardware =>
      'Чи має пристрій обладнання Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Чи має пристрій обладнання GPS (супутникове позиціонування).';

  @override
  String get glossaryEsimCapable =>
      'Чи має пристрій увімкнену мікросхему eSIM. Перевірка потребує Android 9 або новішого і ніколи не читає EID чи ідентифікатор профілю.';

  @override
  String get glossaryDownstreamBandwidth =>
      'Оцінка вхідної (завантаження) пропускної здатності мережі від Android у кілобітах за секунду. Це оцінка, а не тест швидкості.';

  @override
  String get glossaryUpstreamBandwidth =>
      'Оцінка вихідної (надсилання) пропускної здатності мережі від Android у кілобітах за секунду. Це оцінка, а не тест швидкості.';

  @override
  String get glossaryAverageCn0 =>
      'Середнє відношення несучої до шуму (C/N0) видимих супутників у дБ-Гц. Вищі значення означають чистіший сигнал.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'Середнє C/N0 для кожного супутникового сузір\'я. Вищі значення означають чистіший сигнал цієї системи.';

  @override
  String get glossaryMockLocation =>
      'Чи це місцеположення надійшло від застосунку імітації, а не від реального обладнання. Імітація корисна для тестів, але це не справжнє місцеположення.';
}
