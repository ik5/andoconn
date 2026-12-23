// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Последнее обновление: $time';
  }

  @override
  String get loadFailed => 'Не удалось прочитать сведения об устройстве.';

  @override
  String get notAvailable => 'Недоступно';

  @override
  String get yes => 'Да';

  @override
  String get no => 'Нет';

  @override
  String get grantPermission => 'Предоставить разрешение';

  @override
  String get openAppSettings => 'Открыть настройки';

  @override
  String get refreshAction => 'Обновить';

  @override
  String get overviewTitle => 'Обзор';

  @override
  String get addressesTitle => 'Интерфейсы, IP и DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Сотовая сеть и SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Местоположение и GPS';

  @override
  String get externalIpTitle => 'Внешний IP';

  @override
  String get airplaneModeLabel => 'Режим полёта';

  @override
  String get dataSaverLabel => 'Экономия трафика';

  @override
  String get defaultNetworkLabel => 'Сеть по умолчанию';

  @override
  String get defaultDataSubscriptionLabel => 'Подписка на данные по умолчанию';

  @override
  String get defaultDataSimLabel => 'SIM для данных по умолчанию';

  @override
  String get androidVersionLabel => 'Версия Android';

  @override
  String get apiLevelLabel => 'Уровень API';

  @override
  String get securityPatchLabel => 'Патч безопасности';

  @override
  String get deviceFeaturesGroupTitle => 'Возможности устройства';

  @override
  String get wifiHardwareLabel => 'Оборудование Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Оборудование сотовой связи';

  @override
  String get bluetoothHardwareLabel => 'Оборудование Bluetooth';

  @override
  String get gpsHardwareLabel => 'Оборудование GPS';

  @override
  String get esimCapableLabel => 'Поддержка eSIM';

  @override
  String get noActiveNetwork => 'Нет активной сети';

  @override
  String subscriptionIdValue(int id) {
    return 'Подписка $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Слот SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Активная сеть $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Устройство $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Сеть по умолчанию';

  @override
  String get networkInterfacesGroupTitle => 'Сетевые интерфейсы';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Сетевые интерфейсы ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Неактивные сетевые интерфейсы ($count)';
  }

  @override
  String get transportsLabel => 'Типы транспорта';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Сотовая';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'WAN с низким энергопотреблением';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Спутник';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Доступ в интернет';

  @override
  String get validatedCapabilityLabel => 'Интернет проверен';

  @override
  String get captivePortalLabel => 'Captive-портал';

  @override
  String get meteredLabel => 'Лимитированная сеть';

  @override
  String get interfaceNameLabel => 'Интерфейс';

  @override
  String get linkAddressesLabel => 'Локальные адреса';

  @override
  String get routesLabel => 'Маршруты';

  @override
  String get dnsServersLabel => 'DNS-серверы';

  @override
  String get searchDomainsLabel => 'Домены поиска';

  @override
  String get privateDnsLabel => 'Частный DNS активен';

  @override
  String get privateDnsHostnameLabel => 'Имя хоста частного DNS';

  @override
  String get httpProxyLabel => 'HTTP-прокси';

  @override
  String get downstreamBandwidthLabel =>
      'Пропускная способность входящая (кбит/с)';

  @override
  String get upstreamBandwidthLabel =>
      'Пропускная способность исходящая (кбит/с)';

  @override
  String get interfaceUpLabel => 'Активен';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Адреса';

  @override
  String get noInterfaces => 'Нет доступных интерфейсов';

  @override
  String get wifiEnabledLabel => 'Wi-Fi включён';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Уровень сигнала (дБм)';

  @override
  String get linkSpeedLabel => 'Скорость соединения (Мбит/с)';

  @override
  String get receiveLinkSpeedLabel => 'Скорость приёма (Мбит/с)';

  @override
  String get transmitLinkSpeedLabel => 'Скорость передачи (Мбит/с)';

  @override
  String get frequencyLabel => 'Частота (МГц)';

  @override
  String get channelLabel => 'Канал';

  @override
  String get bandLabel => 'Диапазон';

  @override
  String get wifiStandardLabel => 'Стандарт Wi-Fi';

  @override
  String get securityTypeLabel => 'Безопасность';

  @override
  String get wifiBand24Ghz => '2,4 ГГц';

  @override
  String get wifiBand5Ghz => '5 ГГц';

  @override
  String get wifiBand6Ghz => '6 ГГц';

  @override
  String get wifiBand60Ghz => '60 ГГц';

  @override
  String get wifiStandardLegacy => '802.11 (устаревший)';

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
  String get wifiSecurityOpen => 'Открытая';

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
      'Для чтения сведений о подключении Wi-Fi требуется разрешение на местоположение.';

  @override
  String get wifiLocationServicesMessage =>
      'Службы геолокации выключены; Android может скрывать имя сети.';

  @override
  String get wifiPreciseLocationMessage =>
      'Для имени сети Wi-Fi требуется разрешение на точное местоположение.';

  @override
  String get cellularDataEnabledLabel => 'Мобильные данные включены';

  @override
  String get carrierNameLabel => 'Оператор';

  @override
  String get displayNameLabel => 'Отображаемое имя';

  @override
  String get subscriptionIdLabel => 'ID подписки';

  @override
  String get simSlotLabel => 'Слот SIM';

  @override
  String get simTypeLabel => 'Тип SIM';

  @override
  String get mobileCountryCodeLabel => 'Код страны мобильной связи (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Код сети мобильной связи (MNC)';

  @override
  String get countryIsoLabel => 'Код страны';

  @override
  String get roamingLabel => 'Роуминг';

  @override
  String get simStateLabel => 'Состояние SIM';

  @override
  String get dataNetworkTypeLabel => 'Тип сети данных';

  @override
  String get voiceNetworkTypeLabel => 'Тип голосовой сети';

  @override
  String get dataStateLabel => 'Состояние данных';

  @override
  String get signalLevelLabel => 'Уровень сигнала';

  @override
  String get signalDbmLabel => 'Уровень сигнала (дБм)';

  @override
  String get signalStrengthsGroupTitle => 'Уровни сигнала';

  @override
  String get noSims => 'Нет сведений о SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'Физическая SIM';

  @override
  String get simStateAbsent => 'Отсутствует';

  @override
  String get simStatePinRequired => 'Требуется PIN';

  @override
  String get simStatePukRequired => 'Требуется PUK';

  @override
  String get simStateNetworkLocked => 'Заблокирована под сеть';

  @override
  String get simStateReady => 'Готова';

  @override
  String get simStateNotReady => 'Не готова';

  @override
  String get simStatePermDisabled => 'Отключена навсегда';

  @override
  String get simStateCardIoError => 'Ошибка ввода-вывода карты';

  @override
  String get simStateCardRestricted => 'Карта ограничена';

  @override
  String get simStateUnknown => 'Неизвестно';

  @override
  String get dataStateDisconnected => 'Отключено';

  @override
  String get dataStateConnecting => 'Подключение';

  @override
  String get dataStateConnected => 'Подключено';

  @override
  String get dataStateSuspended => 'Приостановлено';

  @override
  String get dataStateDisconnecting => 'Отключение';

  @override
  String get dataStateHandoverInProgress => 'Выполняется переключение';

  @override
  String get dataStateUnknown => 'Неизвестно';

  @override
  String get phonePermissionRationale =>
      'Для сведений о SIM и сотовой сети требуется разрешение на состояние телефона.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth поддерживается';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth включён';

  @override
  String get bondedDevicesGroupTitle => 'Сопряжённые устройства';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Сопряжённые устройства ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Подключённые устройства';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Подключённые устройства ($count)';
  }

  @override
  String get deviceNameLabel => 'Имя';

  @override
  String get deviceTypeLabel => 'Тип';

  @override
  String get profileLabel => 'Профиль';

  @override
  String get noBondedDevices => 'Нет сопряжённых устройств';

  @override
  String get noConnectedDevices => 'Нет подключённых устройств';

  @override
  String get bluetoothDeviceTypeClassic => 'Классический';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Двойной режим';

  @override
  String get bluetoothDeviceTypeUnknown => 'Неизвестно';

  @override
  String get bluetoothProfileHeadset => 'Гарнитура';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Здоровье';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'GATT-сервер';

  @override
  String get bluetoothProfileHidDevice => 'Устройство HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'Для сведений Bluetooth требуется разрешение на устройства поблизости.';

  @override
  String get locationServicesLabel => 'Службы геолокации';

  @override
  String get gpsProviderLabel => 'Поставщик GPS';

  @override
  String get networkProviderLabel => 'Сетевой поставщик';

  @override
  String get passiveProviderLabel => 'Пассивный поставщик';

  @override
  String get fusedProviderLabel => 'Объединённый поставщик';

  @override
  String get providersLabel => 'Включённые поставщики';

  @override
  String get locationFixGroupTitle => 'Последние известные местоположения';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Последние известные местоположения ($count)';
  }

  @override
  String get providerLabel => 'Поставщик';

  @override
  String get latitudeLabel => 'Широта';

  @override
  String get longitudeLabel => 'Долгота';

  @override
  String get accuracyLabel => 'Точность (м)';

  @override
  String get altitudeLabel => 'Высота (м)';

  @override
  String get speedLabel => 'Скорость (м/с)';

  @override
  String get bearingLabel => 'Направление (°)';

  @override
  String get fixTimeLabel => 'Время определения';

  @override
  String get mockLocationLabel => 'Имитированное местоположение';

  @override
  String get noLocationFixes => 'Местоположение недоступно';

  @override
  String get gnssGroupTitle => 'GNSS / спутники';

  @override
  String get satellitesVisibleLabel => 'Видимые спутники';

  @override
  String get satellitesUsedLabel => 'Использовано в определении';

  @override
  String get constellationsLabel => 'Созвездия';

  @override
  String get averageCn0Label => 'Средний сигнал (C/N0 дБ-Гц)';

  @override
  String get constellationAverageCn0Label =>
      'Сигнал по созвездиям (C/N0 дБ-Гц)';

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
  String get constellationUnknown => 'Неизвестно';

  @override
  String get constellationOther => 'Другое';

  @override
  String get locationPermissionRationale =>
      'Для сведений о местоположении устройства требуется разрешение на местоположение.';

  @override
  String get preciseLocationRationale =>
      'Для сведений о спутниках GNSS требуется разрешение на точное местоположение.';

  @override
  String get externalIpDescription =>
      'Внешний IP не считывается автоматически. Нажмите кнопку, чтобы запросить у ipify.org публичные адреса IPv4 и IPv6. ipify.org увидит ваш IP-адрес.';

  @override
  String get externalIpProviderNote =>
      'Служба: ipify.org (HTTPS, только по запросу)';

  @override
  String get checkExternalIpButton => 'Проверить внешний IP';

  @override
  String get checkingExternalIp => 'Проверка внешнего IP…';

  @override
  String get ipv4AddressLabel => 'Адрес IPv4';

  @override
  String get ipv6AddressLabel => 'Адрес IPv6';

  @override
  String get externalIpNotChecked => 'Ещё не проверено';

  @override
  String get externalIpLookupFailed => 'Запрос не выполнен';

  @override
  String get externalIpNoIpv6 =>
      'Недоступно — нет подключения IPv6 или запрос не выполнен';

  @override
  String get appearanceTitle => 'Оформление';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageDirectionNote =>
      'Языки с письмом справа налево меняют направление интерфейса.';

  @override
  String versionValue(String version) {
    return 'Версия $version';
  }

  @override
  String get close => 'Закрыть';

  @override
  String get glossaryAirplaneMode =>
      'Режим полёта отключает радиомодули Wi-Fi, сотовой связи и Bluetooth, поэтому телефон не может подключаться к сетям, пока режим не выключен.';

  @override
  String get glossaryDataSaver =>
      'Экономия трафика Android ограничивает фоновое использование мобильных данных приложениями, если им не разрешён неограниченный доступ.';

  @override
  String get glossaryDefaultNetwork =>
      'Сеть, которую Android сейчас предпочитает для интернет-трафика, например Wi-Fi или мобильные данные. Значение перечисляет типы транспорта.';

  @override
  String get glossaryDefaultDataSubscription =>
      'ID подписки, которую Android по умолчанию использует для мобильных данных, обычно выбранная SIM или eSIM.';

  @override
  String get glossaryDefaultDataSim =>
      'Определяет SIM или eSIM, которую Android использует для мобильных данных по умолчанию. В обзоре показано имя этой SIM; здесь — является ли эта подписка основной.';

  @override
  String get glossaryTransports =>
      'Типы сетевых каналов, используемых этой сетью, например Wi-Fi, сотовая связь, Ethernet, VPN или Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Считает ли Android, что эта сеть имеет доступ в интернет.';

  @override
  String get glossaryValidatedInternet =>
      'Удалось ли Android проверить, что эта сеть действительно имеет работающий доступ в интернет.';

  @override
  String get glossaryCaptivePortal =>
      'Находится ли эта сеть за captive-порталом, например страницей входа в отеле или кафе.';

  @override
  String get glossaryMetered =>
      'Считается ли эта сеть лимитированной, то есть может ли трафик расходовать лимит или стоить денег.';

  @override
  String get glossaryInterfaceName =>
      'Системный сетевой интерфейс, используемый для этого подключения, например wlan0 для Wi-Fi или rmnet0 для сотовой связи.';

  @override
  String get glossaryLocalAddresses =>
      'IP-адреса и длины префиксов, назначенные устройству в этой сети, в нотации CIDR, например 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Записи таблицы маршрутизации этой сети. Каждая строка показывает назначение, шлюз, через который идут пакеты (обозначен стрелкой), и исходящий интерфейс в квадратных скобках.';

  @override
  String get glossaryDnsServers =>
      'Серверы системы доменных имён (DNS), преобразующие имена хостов в IP-адреса.';

  @override
  String get glossarySearchDomains =>
      'Доменные суффиксы, которые Android добавляет при использовании короткого имени хоста в этой сети.';

  @override
  String get glossaryPrivateDnsActive =>
      'Активен ли частный DNS Android (DNS поверх TLS) для этой сети.';

  @override
  String get glossaryPrivateDnsHostname =>
      'Имя хоста сервера частного DNS, если Android его использует.';

  @override
  String get glossaryHttpProxy =>
      'HTTP-прокси, используемый Android для этой сети, если он есть. При прямом подключении отображается «Недоступно».';

  @override
  String get glossaryInterfaceUp =>
      'Активен ли сетевой интерфейс и способен ли он передавать трафик.';

  @override
  String get glossaryMtu =>
      'Максимальный блок передачи (MTU): наибольший размер IP-пакета, который интерфейс может отправить без фрагментации, в байтах.';

  @override
  String get glossaryInterfaceAddresses =>
      'IP-адреса, назначенные этому сетевому интерфейсу сейчас.';

  @override
  String get glossaryWifiEnabled => 'Включён ли радиомодуль Wi-Fi.';

  @override
  String get glossarySsid =>
      'SSID — имя сети Wi-Fi. Android может скрывать его без разрешения на местоположение или когда службы геолокации выключены.';

  @override
  String get glossaryWifiSignalStrength =>
      'Уровень сигнала в дБм (децибелы относительно одного милливатта). Значения ближе к 0 сильнее; например, −40 дБм сильнее, чем −80 дБм.';

  @override
  String get glossaryLinkSpeed =>
      'Текущая скорость канала Wi-Fi между телефоном и точкой доступа в мегабитах в секунду.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'Текущая скорость приёма (загрузки) канала Wi-Fi в мегабитах в секунду.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'Текущая скорость передачи (отправки) канала Wi-Fi в мегабитах в секунду.';

  @override
  String get glossaryFrequency =>
      'Центральная частота канала Wi-Fi в мегагерцах (МГц).';

  @override
  String get glossaryChannel =>
      'Номер канала Wi-Fi в пределах его диапазона частот.';

  @override
  String get glossaryBand =>
      'Используемый диапазон частот Wi-Fi, например 2,4 ГГц, 5 ГГц, 6 ГГц или 60 ГГц.';

  @override
  String get glossaryWifiStandard =>
      'Поколение Wi-Fi или стандарт IEEE 802.11, используемый подключением, например Wi-Fi 5 (802.11ac) или Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'Протокол безопасности, защищающий подключение Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Включены ли мобильные данные для основной подписки на данные.';

  @override
  String get glossaryCarrierName =>
      'Название оператора, сохранённое в профиле SIM или eSIM. Некоторые устройства могут его скрывать или оставлять пустым.';

  @override
  String get glossaryDisplayName =>
      'Видимое имя, которое Android назначает этой SIM или eSIM, часто имя оператора или пользовательская метка.';

  @override
  String get glossarySubscriptionId =>
      'Числовой идентификатор подписки SIM или eSIM в Android. Это не номер телефона и не ICCID.';

  @override
  String get glossarySimSlot =>
      'Логический индекс слота SIM, который Android сообщает для этой подписки. Он не обязательно совпадает с физическим лотком SIM.';

  @override
  String get glossarySimType =>
      'Сообщает ли Android, что эта подписка — встроенная SIM (eSIM) или физическая SIM. Поле доступно на Android 9 и новее.';

  @override
  String get glossaryMcc =>
      'Код страны мобильной связи (MCC): трёхзначный номер, определяющий страну домашней сети SIM.';

  @override
  String get glossaryMnc =>
      'Код сети мобильной связи (MNC): цифры, определяющие оператора внутри страны.';

  @override
  String get glossaryCountryIso =>
      'Код страны ISO, связанный с SIM или текущей регистрацией, например us или gb.';

  @override
  String get glossaryRoaming =>
      'Зарегистрирован ли телефон сейчас в сети за пределами домашней сети SIM.';

  @override
  String get glossarySimState =>
      'Текущее состояние SIM-карты, например «Готова», «Требуется PIN» или «Отсутствует».';

  @override
  String get glossaryDataNetworkType =>
      'Технология мобильной сети, используемая сейчас для данных, например LTE или 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'Технология мобильной сети, используемая сейчас для голосовых вызовов, например LTE или 5G NR.';

  @override
  String get glossaryDataState =>
      'Текущее состояние соединения мобильных данных, например «Подключено», «Подключение» или «Отключено».';

  @override
  String get glossarySignalLevel =>
      'Общий уровень сигнала по данным Android, обычно от 0 (нет) до 4 (сильный).';

  @override
  String get glossaryBluetoothSupported =>
      'Есть ли у устройства оборудование и поддержка Bluetooth.';

  @override
  String get glossaryBluetoothEnabled => 'Включён ли радиомодуль Bluetooth.';

  @override
  String get glossaryDeviceName => 'Имя, сообщаемое Bluetooth-устройством.';

  @override
  String get glossaryDeviceType =>
      'Тип радиомодуля Bluetooth: классический (BR/EDR), Low Energy (BLE) или двойной режим (оба).';

  @override
  String get glossaryProfile =>
      'Профиль Bluetooth, используемый этим подключённым устройством; описывает тип предоставляемой услуги.';

  @override
  String get glossaryLocationServices =>
      'Включён ли системный переключатель геолокации Android.';

  @override
  String get glossaryGpsProvider =>
      'Поставщик геолокации GPS использует спутниковые сигналы для точного определения позиции.';

  @override
  String get glossaryNetworkProvider =>
      'Сетевой поставщик геолокации включён. Он оценивает позицию по сигналам Wi-Fi и сотовой связи.';

  @override
  String get glossaryPassiveProvider =>
      'Пассивный поставщик геолокации получает обновления местоположения от других приложений, не запрашивая собственные.';

  @override
  String get glossaryEnabledProviders =>
      'Поставщики геолокации, которым Android сейчас разрешает передавать сведения о местоположении.';

  @override
  String get glossaryProvider =>
      'Поставщик геолокации, определивший эту позицию, например GPS, сеть, пассивный или объединённый.';

  @override
  String get glossaryLatitude =>
      'Широта в десятичных градусах. Положительные значения — к северу от экватора, отрицательные — к югу.';

  @override
  String get glossaryLongitude =>
      'Долгота в десятичных градусах. Положительные значения — к востоку от нулевого меридиана, отрицательные — к западу.';

  @override
  String get glossaryAccuracy =>
      'Оценочный радиус горизонтальной точности в метрах. Меньшие значения точнее.';

  @override
  String get glossaryAltitude => 'Высота над опорным эллипсоидом в метрах.';

  @override
  String get glossarySpeed => 'Скорость относительно земли в метрах в секунду.';

  @override
  String get glossaryBearing =>
      'Направление движения в градусах по часовой стрелке от севера, от 0 до 360.';

  @override
  String get glossaryFixTime =>
      'Время, когда было зафиксировано местоположение.';

  @override
  String get glossarySatellitesVisible =>
      'Количество спутников GNSS, видимых приёмнику в данный момент.';

  @override
  String get glossarySatellitesUsed =>
      'Количество видимых спутников GNSS, использованных для расчёта последнего определения.';

  @override
  String get glossaryConstellations =>
      'Спутниковые навигационные системы, входящие в GNSS, например GPS, GLONASS, BeiDou и Galileo, с количеством спутников.';

  @override
  String get glossaryIpv4Address =>
      'Публичный адрес IPv4, возвращённый ipify.org для интернет-подключения устройства, если доступен.';

  @override
  String get glossaryIpv6Address =>
      'Публичный адрес IPv6, возвращённый ipify.org, если подключение поддерживает IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi — беспроводная локальная сеть, используемая для интернета и локальных подключений.';

  @override
  String get glossaryTransportCellular =>
      'Сотовая связь использует радиосеть мобильного оператора для звонков и мобильных данных.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet — проводное сетевое подключение, часто через USB-C или док-станцию на телефонах.';

  @override
  String get glossaryTransportVpn =>
      'VPN означает виртуальную частную сеть. Android направляет трафик через защищённый туннель, и приложения видят VPN как активную сеть.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth — беспроводная технология малого радиуса действия. Android может использовать её для доступа в сеть через Bluetooth-модем или персональную сеть.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware позволяет близким устройствам общаться напрямую без точки доступа.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) — беспроводной транспорт с низким энергопотреблением для небольших сетей IoT.';

  @override
  String get glossaryTransportUsb =>
      'USB-сеть передаёт сетевой трафик через USB-кабель или адаптер.';

  @override
  String get glossaryTransportSatellite =>
      'Спутниковая сеть использует спутниковый канал для связи, часто в удалённых районах.';

  @override
  String get glossaryTransportThread =>
      'Thread — ячеистый протокол с низким энергопотреблением для устройств умного дома. Android может использовать его как транспорт IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'Диапазон 2,4 ГГц проходит дальше и лучше сквозь стены, но он медленнее и более перегружен.';

  @override
  String get glossaryBand5Ghz =>
      'Диапазон 5 ГГц быстрее 2,4 ГГц и имеет меньше помех, но меньшую дальность.';

  @override
  String get glossaryBand6Ghz =>
      'Диапазон 6 ГГц используется Wi-Fi 6E и Wi-Fi 7. Он даёт больше спектра и меньше перегрузки, но меньшую дальность.';

  @override
  String get glossaryBand60Ghz =>
      'Диапазон 60 ГГц (WiGig) обеспечивает очень высокие скорости на очень коротких расстояниях.';

  @override
  String get glossaryStandardLegacy =>
      'Старые стандарты 802.11 до Wi-Fi 4. Они медленные и устарели.';

  @override
  String get glossaryStandard11n =>
      '802.11n — это Wi-Fi 4. Он ввёл MIMO и работает в диапазонах 2,4 и 5 ГГц.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac — это Wi-Fi 5. Он принёс более высокие скорости, в основном в диапазоне 5 ГГц.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax — это Wi-Fi 6 или Wi-Fi 6E. Он повышает эффективность в перегруженных сетях; 6E добавляет диапазон 6 ГГц.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad — это WiGig на 60 ГГц. Он очень быстрый на очень коротких расстояниях.';

  @override
  String get glossaryStandard11be =>
      '802.11be — это Wi-Fi 7. Он обеспечивает более высокие скорости и меньшую задержку в диапазонах 2,4, 5 и 6 ГГц.';

  @override
  String get glossarySecurityOpen =>
      'В открытой сети Wi-Fi нет шифрования и пароля, поэтому соседние устройства потенциально могут наблюдать трафик.';

  @override
  String get glossarySecurityWep =>
      'WEP — устаревший и небезопасный стандарт шифрования Wi-Fi, который легко взломать.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK использует общий пароль. WPA2 надёжнее исходного WPA.';

  @override
  String get glossarySecurityEap =>
      'Корпоративный Wi-Fi использует EAP (расширяемый протокол аутентификации) с сервером входа или сертификатом вместо одного общего пароля.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal использует SAE (одновременная аутентификация равных) для защиты паролей от офлайн-подбора.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) шифрует трафик в открытой сети Wi-Fi, не требуя общего пароля.';

  @override
  String get glossarySecurityOsen =>
      'OSEN — режим безопасности Hotspot 2.0 для открытых сетей Wi-Fi мобильных операторов.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK — китайский стандарт безопасности WLAN с предварительно общим ключом.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert — китайский стандарт безопасности WLAN с сертификатами.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise использует аутентификацию EAP с более стойкой криптографией для корпоративных сетей.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192-bit — режим WPA3-Enterprise с криптостойкостью 192 бита.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) версий 1 и 2 обеспечивают автоматический безопасный роуминг между участвующими хотспотами.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint версии 3 добавляет дополнительные функции безопасности и приватности для автоматического роуминга между хотспотами.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, протокол предоставления устройств) безопасно настраивает Wi-Fi-устройства с помощью QR-кода или NFC.';

  @override
  String get glossarySimTypeEsim =>
      'eSIM — встроенная перепрограммируемая микросхема SIM. Профили оператора загружаются вместо замены карты.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Физическая SIM — съёмная карта, хранящая подписку оператора.';

  @override
  String get glossarySimStateAbsent => 'В этом слоте не обнаружена SIM-карта.';

  @override
  String get glossarySimStatePinRequired =>
      'SIM заблокирована и требует PIN-код для разблокировки.';

  @override
  String get glossarySimStatePukRequired =>
      'SIM заблокирована после слишком многих неверных попыток PIN и требует PUK-код оператора.';

  @override
  String get glossarySimStateNetworkLocked =>
      'SIM заблокирована под конкретную сеть оператора.';

  @override
  String get glossarySimStateReady => 'SIM готова к использованию.';

  @override
  String get glossarySimStateNotReady =>
      'SIM присутствует, но ещё не готова, например инициализируется.';

  @override
  String get glossarySimStatePermDisabled =>
      'SIM окончательно отключена оператором или системой.';

  @override
  String get glossarySimStateCardIoError =>
      'Телефон не смог связаться с SIM-картой.';

  @override
  String get glossarySimStateCardRestricted =>
      'SIM ограничена политикой оператора.';

  @override
  String get glossaryDataStateDisconnected =>
      'Нет активного соединения мобильных данных.';

  @override
  String get glossaryDataStateConnecting =>
      'Телефон устанавливает соединение мобильных данных.';

  @override
  String get glossaryDataStateConnected =>
      'Соединение мобильных данных активно.';

  @override
  String get glossaryDataStateSuspended =>
      'Соединение мобильных данных временно приостановлено.';

  @override
  String get glossaryDataStateDisconnecting =>
      'Телефон завершает соединение мобильных данных.';

  @override
  String get glossaryDataStateHandover =>
      'Соединение мобильных данных переключается между технологиями сети или сотами.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) — стандарт сотовой связи пятого поколения с более высокими скоростями и меньшей задержкой, чем 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) — стандарт сотовой связи четвёртого поколения (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ — усовершенствованная технология передачи данных 3G, быстрее базовой HSPA.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) — технология мобильной передачи данных 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) добавляет более быструю загрузку в сети UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) добавляет более быструю отправку в сети UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) — стандарт сотовой связи 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA — стандарт сотовой связи 3G, используемый в основном в Китае.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized ревизия B) — более быстрый стандарт передачи данных CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized ревизия A) — стандарт передачи данных CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized ревизия 0) — ранний стандарт передачи данных CDMA 3G.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) — технология CDMA/EVDO, взаимодействующая с LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN — Interworking WLAN, используется для сотовых услуг, например Wi-Fi-звонков через Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) — более старый стандарт сотовой связи 2G/3G.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) — технология передачи данных 2,5G поверх GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) — ранняя технология передачи данных 2G.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) — стандарт сотовой связи 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) — устаревшая технология транкинговой радиосвязи и сотовой связи.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT — это CDMA2000 1x, технология передачи данных CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Classic (BR/EDR) используется для старых аудио- и данных-профилей.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) оптимизирован для устройств с низким энергопотреблением, например датчиков и носимых устройств.';

  @override
  String get glossaryDeviceTypeDual =>
      'Bluetooth-устройство с двойным режимом поддерживает и Bluetooth Classic, и Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'Профиль гарнитуры передаёт звук гарнитуры и сигнал микрофона.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) передаёт стереозвук высокого качества на наушники или колонки.';

  @override
  String get glossaryProfileHealth =>
      'Профиль Health используется медицинскими Bluetooth-устройствами.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) — протокол обмена данными для устройств Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'Устройство выступает как GATT-сервер, предоставляя данные Bluetooth Low Energy другому устройству.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) используется клавиатурами, мышами, игровыми контроллерами и подобными устройствами.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) позволяет автомобилю или другому устройству использовать SIM телефона для звонков.';

  @override
  String get glossaryConstellationGps =>
      'GPS — Глобальная система позиционирования США.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS — российская спутниковая навигационная система.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou — китайская спутниковая навигационная система.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo — спутниковая навигационная система Европейского союза.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS — японская квазизенитная спутниковая система, улучшающая покрытие GPS в Японии и Азиатско-Тихоокеанском регионе.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (спутниковая система функционального дополнения) повышает точность позиционирования с помощью геостационарных спутников.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC — региональная спутниковая навигационная система Индии (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Другое спутниковое навигационное созвездие, не указанное отдельно.';

  @override
  String get glossaryUnknown =>
      'Android не смог определить это значение или не распознаёт переданное значение.';

  @override
  String get glossaryFusedProvider =>
      'Объединённый поставщик геолокации сочетает сигналы GPS, Wi-Fi, сотовой связи и датчиков для эффективной оценки позиции.';

  @override
  String get glossaryAndroidVersion =>
      'Версия Android, сообщаемая устройством. Новые версии дают больше данных, но правила разрешений и производителей по-прежнему различаются.';

  @override
  String get glossaryApiLevel =>
      'Числовой уровень API Android; например, 24 означает Android 7.0, а 35 — Android 15.';

  @override
  String get glossarySecurityPatch =>
      'Дата патча безопасности Android. Старый патч может объяснять ограниченное или изменённое поведение.';

  @override
  String get glossaryWifiHardware =>
      'Есть ли у устройства оборудование Wi-Fi. При значении «Нет» строки Wi-Fi остаются «Недоступно».';

  @override
  String get glossaryTelephonyHardware =>
      'Есть ли у устройства оборудование сотовой связи. При значении «Нет» строки SIM и мобильных данных остаются «Недоступно».';

  @override
  String get glossaryBluetoothHardware =>
      'Есть ли у устройства оборудование Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Есть ли у устройства оборудование GPS (спутниковое позиционирование).';

  @override
  String get glossaryEsimCapable =>
      'Есть ли у устройства включённая микросхема eSIM. Проверка требует Android 9 или новее и никогда не читает EID или идентификатор профиля.';

  @override
  String get glossaryDownstreamBandwidth =>
      'Оценка входящей (загрузка) пропускной способности сети Android в килобитах в секунду. Это оценка, а не тест скорости.';

  @override
  String get glossaryUpstreamBandwidth =>
      'Оценка исходящей (отправка) пропускной способности сети Android в килобитах в секунду. Это оценка, а не тест скорости.';

  @override
  String get glossaryAverageCn0 =>
      'Среднее отношение несущей к шуму (C/N0) видимых спутников в дБ-Гц. Более высокие значения означают более чистый сигнал.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'Среднее C/N0 для каждого спутникового созвездия. Более высокие значения означают более чистый сигнал этой системы.';

  @override
  String get glossaryMockLocation =>
      'Получено ли это местоположение от приложения имитации, а не от реального оборудования. Имитация полезна для тестов, но это не настоящее местоположение.';
}
