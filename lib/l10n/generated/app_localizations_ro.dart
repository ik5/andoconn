// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Ultima actualizare: $time';
  }

  @override
  String get loadFailed => 'Nu s-au putut citi informațiile dispozitivului.';

  @override
  String get notAvailable => 'Indisponibil';

  @override
  String get yes => 'Da';

  @override
  String get no => 'Nu';

  @override
  String get grantPermission => 'Acordă permisiunea';

  @override
  String get openAppSettings => 'Deschide setările';

  @override
  String get refreshAction => 'Reîmprospătează';

  @override
  String get overviewTitle => 'Prezentare generală';

  @override
  String get addressesTitle => 'Interfețe, IP și DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Celular și SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Locație și GPS';

  @override
  String get externalIpTitle => 'IP extern';

  @override
  String get airplaneModeLabel => 'Mod avion';

  @override
  String get dataSaverLabel => 'Economisire date';

  @override
  String get defaultNetworkLabel => 'Rețea implicită';

  @override
  String get defaultDataSubscriptionLabel => 'Abonament de date implicit';

  @override
  String get defaultDataSimLabel => 'SIM de date implicit';

  @override
  String get androidVersionLabel => 'Versiune Android';

  @override
  String get apiLevelLabel => 'Nivel API';

  @override
  String get securityPatchLabel => 'Patch de securitate';

  @override
  String get deviceFeaturesGroupTitle => 'Funcții ale dispozitivului';

  @override
  String get wifiHardwareLabel => 'Hardware Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Hardware celular';

  @override
  String get bluetoothHardwareLabel => 'Hardware Bluetooth';

  @override
  String get gpsHardwareLabel => 'Hardware GPS';

  @override
  String get esimCapableLabel => 'Compatibil eSIM';

  @override
  String get noActiveNetwork => 'Nicio rețea activă';

  @override
  String subscriptionIdValue(int id) {
    return 'Abonament $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Slot SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Rețea activă $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Dispozitiv $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Rețea implicită';

  @override
  String get networkInterfacesGroupTitle => 'Interfețe de rețea';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Interfețe de rețea ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Interfețe de rețea inactive ($count)';
  }

  @override
  String get transportsLabel => 'Tipuri de transport';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Celular';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'WAN de consum redus';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satelit';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacitate internet';

  @override
  String get validatedCapabilityLabel => 'Internet validat';

  @override
  String get captivePortalLabel => 'Portal captiv';

  @override
  String get meteredLabel => 'Rețea contorizată';

  @override
  String get interfaceNameLabel => 'Interfață';

  @override
  String get linkAddressesLabel => 'Adrese locale';

  @override
  String get routesLabel => 'Rute';

  @override
  String get dnsServersLabel => 'Servere DNS';

  @override
  String get searchDomainsLabel => 'Domenii de căutare';

  @override
  String get privateDnsLabel => 'DNS privat activ';

  @override
  String get privateDnsHostnameLabel => 'Nume de gazdă DNS privat';

  @override
  String get httpProxyLabel => 'Proxy HTTP';

  @override
  String get downstreamBandwidthLabel => 'Lățime de bandă descendentă (kbps)';

  @override
  String get upstreamBandwidthLabel => 'Lățime de bandă ascendentă (kbps)';

  @override
  String get interfaceUpLabel => 'Activă';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Adrese';

  @override
  String get noInterfaces => 'Nicio interfață disponibilă';

  @override
  String get wifiEnabledLabel => 'Wi-Fi activat';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Intensitatea semnalului (dBm)';

  @override
  String get linkSpeedLabel => 'Viteza conexiunii (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'Viteza de recepție (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'Viteza de transmisie (Mbps)';

  @override
  String get frequencyLabel => 'Frecvență (MHz)';

  @override
  String get channelLabel => 'Canal';

  @override
  String get bandLabel => 'Bandă';

  @override
  String get wifiStandardLabel => 'Standard Wi-Fi';

  @override
  String get securityTypeLabel => 'Securitate';

  @override
  String get wifiBand24Ghz => '2,4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 vechi';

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
  String get wifiSecurityOpen => 'Deschisă';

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
  String get wifiSecurityEapWpa3Enterprise192Bit => 'WPA3-Enterprise 192 biți';

  @override
  String get wifiSecurityPasspointR1R2 => 'Passpoint R1/R2';

  @override
  String get wifiSecurityPasspointR3 => 'Passpoint R3';

  @override
  String get wifiSecurityDpp => 'Wi-Fi Easy Connect (DPP)';

  @override
  String get wifiPermissionRationale =>
      'Permisiunea de locație este necesară pentru detalii despre conexiunea Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'Serviciile de locație sunt oprite; Android poate ascunde numele rețelei.';

  @override
  String get wifiPreciseLocationMessage =>
      'Permisiunea de locație precisă este necesară pentru numele rețelei Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Date mobile activate';

  @override
  String get carrierNameLabel => 'Operator';

  @override
  String get displayNameLabel => 'Nume afișat';

  @override
  String get subscriptionIdLabel => 'ID abonament';

  @override
  String get simSlotLabel => 'Slot SIM';

  @override
  String get simTypeLabel => 'Tip SIM';

  @override
  String get mobileCountryCodeLabel => 'Cod de țară mobil (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Cod de rețea mobil (MNC)';

  @override
  String get countryIsoLabel => 'Cod de țară';

  @override
  String get roamingLabel => 'Roaming';

  @override
  String get simStateLabel => 'Starea SIM';

  @override
  String get dataNetworkTypeLabel => 'Tip rețea de date';

  @override
  String get voiceNetworkTypeLabel => 'Tip rețea vocală';

  @override
  String get dataStateLabel => 'Starea datelor';

  @override
  String get signalLevelLabel => 'Nivel semnal';

  @override
  String get signalDbmLabel => 'Intensitatea semnalului (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensități semnal';

  @override
  String get noSims => 'Nu există informații SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM fizic';

  @override
  String get simStateAbsent => 'Absent';

  @override
  String get simStatePinRequired => 'PIN necesar';

  @override
  String get simStatePukRequired => 'PUK necesar';

  @override
  String get simStateNetworkLocked => 'Blocat pe rețea';

  @override
  String get simStateReady => 'Pregătit';

  @override
  String get simStateNotReady => 'Nepregătit';

  @override
  String get simStatePermDisabled => 'Dezactivat permanent';

  @override
  String get simStateCardIoError => 'Eroare I/O card';

  @override
  String get simStateCardRestricted => 'Card restricționat';

  @override
  String get simStateUnknown => 'Necunoscut';

  @override
  String get dataStateDisconnected => 'Deconectat';

  @override
  String get dataStateConnecting => 'Se conectează';

  @override
  String get dataStateConnected => 'Conectat';

  @override
  String get dataStateSuspended => 'Suspendat';

  @override
  String get dataStateDisconnecting => 'Se deconectează';

  @override
  String get dataStateHandoverInProgress => 'Transfer în curs';

  @override
  String get dataStateUnknown => 'Necunoscut';

  @override
  String get phonePermissionRationale =>
      'Permisiunea de stare a telefonului este necesară pentru detalii SIM și celulare.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth acceptat';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth activat';

  @override
  String get bondedDevicesGroupTitle => 'Dispozitive asociate';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Dispozitive asociate ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Dispozitive conectate';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Dispozitive conectate ($count)';
  }

  @override
  String get deviceNameLabel => 'Nume';

  @override
  String get deviceTypeLabel => 'Tip';

  @override
  String get profileLabel => 'Profil';

  @override
  String get noBondedDevices => 'Niciun dispozitiv asociat';

  @override
  String get noConnectedDevices => 'Niciun dispozitiv conectat';

  @override
  String get bluetoothDeviceTypeClassic => 'Clasic';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Mod dual';

  @override
  String get bluetoothDeviceTypeUnknown => 'Necunoscut';

  @override
  String get bluetoothProfileHeadset => 'Cască';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Sănătate';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'Server GATT';

  @override
  String get bluetoothProfileHidDevice => 'Dispozitiv HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'Permisiunea pentru dispozitive din apropiere este necesară pentru detalii Bluetooth.';

  @override
  String get locationServicesLabel => 'Servicii de locație';

  @override
  String get gpsProviderLabel => 'Furnizor GPS';

  @override
  String get networkProviderLabel => 'Furnizor rețea';

  @override
  String get passiveProviderLabel => 'Furnizor pasiv';

  @override
  String get fusedProviderLabel => 'Furnizor unificat';

  @override
  String get providersLabel => 'Furnizori activați';

  @override
  String get locationFixGroupTitle => 'Ultimele locații cunoscute';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Ultimele locații cunoscute ($count)';
  }

  @override
  String get providerLabel => 'Furnizor';

  @override
  String get latitudeLabel => 'Latitudine';

  @override
  String get longitudeLabel => 'Longitudine';

  @override
  String get accuracyLabel => 'Precizie (m)';

  @override
  String get altitudeLabel => 'Altitudine (m)';

  @override
  String get speedLabel => 'Viteză (m/s)';

  @override
  String get bearingLabel => 'Direcție (°)';

  @override
  String get fixTimeLabel => 'Ora determinării';

  @override
  String get mockLocationLabel => 'Locație simulată';

  @override
  String get noLocationFixes => 'Nicio locație disponibilă';

  @override
  String get gnssGroupTitle => 'GNSS / sateliți';

  @override
  String get satellitesVisibleLabel => 'Sateliți în rază';

  @override
  String get satellitesUsedLabel => 'Utilizați la determinare';

  @override
  String get constellationsLabel => 'Constelații';

  @override
  String get averageCn0Label => 'Semnal mediu (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label =>
      'Semnal pe constelație (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'Necunoscută';

  @override
  String get constellationOther => 'Alta';

  @override
  String get locationPermissionRationale =>
      'Permisiunea de locație este necesară pentru detaliile de locație ale dispozitivului.';

  @override
  String get preciseLocationRationale =>
      'Permisiunea de locație precisă este necesară pentru detaliile sateliților GNSS.';

  @override
  String get externalIpDescription =>
      'IP-ul extern nu este citit automat. Apasă butonul pentru a interoga ipify.org despre adresele IPv4 și IPv6 publice. ipify.org îți va vedea adresa IP.';

  @override
  String get externalIpProviderNote =>
      'Serviciu: ipify.org (HTTPS, doar la cerere)';

  @override
  String get checkExternalIpButton => 'Verifică IP extern';

  @override
  String get checkingExternalIp => 'Se verifică IP extern…';

  @override
  String get ipv4AddressLabel => 'Adresă IPv4';

  @override
  String get ipv6AddressLabel => 'Adresă IPv6';

  @override
  String get externalIpNotChecked => 'Neverificat încă';

  @override
  String get externalIpLookupFailed => 'Cererea a eșuat';

  @override
  String get externalIpNoIpv6 =>
      'Indisponibil — fără conexiune IPv6 sau cererea a eșuat';

  @override
  String get appearanceTitle => 'Aspect';

  @override
  String get themeSystem => 'Implicit al sistemului';

  @override
  String get themeLight => 'Luminoasă';

  @override
  String get themeDark => 'Întunecată';

  @override
  String get languageTitle => 'Limbă';

  @override
  String get languageDirectionNote =>
      'Limbile scris de la dreapta la stânga inversează direcția aspectului.';

  @override
  String versionValue(String version) {
    return 'Versiunea $version';
  }

  @override
  String get close => 'Închide';

  @override
  String get glossaryAirplaneMode =>
      'Modul avion oprește radiourile Wi-Fi, celular și Bluetooth, astfel încât telefonul nu se poate conecta la rețele până când nu este dezactivat.';

  @override
  String get glossaryDataSaver =>
      'Economisirea datelor din Android limitează utilizarea datelor mobile în fundal pentru aplicații, dacă nu li se permite acces nerestricționat.';

  @override
  String get glossaryDefaultNetwork =>
      'Rețeaua pe care Android o preferă acum pentru traficul de internet, de exemplu Wi-Fi sau date mobile. Valoarea afișează tipurile ei de transport.';

  @override
  String get glossaryDefaultDataSubscription =>
      'ID-ul abonamentului pe care Android îl folosește implicit pentru date mobile, de obicei SIM-ul sau eSIM-ul selectat.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifică SIM-ul sau eSIM-ul folosit implicit de Android pentru date mobile. În Prezentare generală apare numele acelui SIM; aici apare dacă acest abonament este cel implicit.';

  @override
  String get glossaryTransports =>
      'Tipurile de legături de rețea folosite de această rețea, precum Wi-Fi, celular, Ethernet, VPN sau Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Dacă Android consideră că această rețea poate ajunge la internet.';

  @override
  String get glossaryValidatedInternet =>
      'Dacă Android a verificat cu succes că această rețea are acces real la internet.';

  @override
  String get glossaryCaptivePortal =>
      'Dacă această rețea se află în spatele unui portal captiv, precum o pagină de autentificare de hotel sau cafenea.';

  @override
  String get glossaryMetered =>
      'Dacă această rețea este tratată ca măsurată, adică utilizarea datelor poate conta într-o limită sau poate costa extra.';

  @override
  String get glossaryInterfaceName =>
      'Interfața de rețea de sistem folosită pentru această conexiune, de exemplu wlan0 pentru Wi-Fi sau rmnet0 pentru celular.';

  @override
  String get glossaryLocalAddresses =>
      'Adresele IP și lungimile de prefix atribuite acestui dispozitiv în rețea, în notație CIDR precum 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Intrările din tabelul de rutare al acestei rețele. Fiecare linie arată o destinație, gateway-ul prin care trec pachetele (marcat cu o săgeată) și interfața de ieșire între paranteze pătrate.';

  @override
  String get glossaryDnsServers =>
      'Servere ale sistemului de nume de domenii (DNS) folosite pentru a transforma numele de gazdă în adrese IP.';

  @override
  String get glossarySearchDomains =>
      'Sufixe de domeniu adăugate de Android când folosești un nume de gazdă scurt în această rețea.';

  @override
  String get glossaryPrivateDnsActive =>
      'Dacă DNS-ul privat al Android (DNS over TLS) este activ pentru această rețea.';

  @override
  String get glossaryPrivateDnsHostname =>
      'Numele de gazdă al serverului DNS privat, dacă Android folosește unul.';

  @override
  String get glossaryHttpProxy =>
      'Proxy-ul HTTP folosit de Android pentru această rețea, dacă există. O conexiune directă apare ca Indisponibil.';

  @override
  String get glossaryInterfaceUp =>
      'Dacă interfața de rețea este activă și poate transporta trafic.';

  @override
  String get glossaryMtu =>
      'Unitatea maximă de transmisie (MTU): cea mai mare dimensiune a unui pachet IP pe care interfața îl poate trimite fără fragmentare, în octeți.';

  @override
  String get glossaryInterfaceAddresses =>
      'Adresele IP atribuite în prezent acestei interfețe de rețea.';

  @override
  String get glossaryWifiEnabled => 'Dacă radioul Wi-Fi este pornit.';

  @override
  String get glossarySsid =>
      'SSID este numele rețelei Wi-Fi. Android îl poate ascunde fără permisiunea de locație sau când serviciile de locație sunt oprite.';

  @override
  String get glossaryWifiSignalStrength =>
      'Intensitatea semnalului în dBm (decibeli față de un miliwatt). Valorile mai apropiate de 0 sunt mai puternice; de exemplu, −40 dBm este mai puternic decât −80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'Viteza actuală a legăturii Wi-Fi dintre telefon și punctul de acces, în megabits pe secundă.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'Viteza actuală a legăturii de recepție (descărcare) Wi-Fi, în megabits pe secundă.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'Viteza actuală a legăturii de transmisie (încărcare) Wi-Fi, în megabits pe secundă.';

  @override
  String get glossaryFrequency =>
      'Frecvența centrală a canalului Wi-Fi, în megahertzi (MHz).';

  @override
  String get glossaryChannel =>
      'Numărul canalului Wi-Fi în banda sa de frecvență.';

  @override
  String get glossaryBand =>
      'Banda de frecvență Wi-Fi folosită, precum 2,4 GHz, 5 GHz, 6 GHz sau 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'Generația Wi-Fi sau standardul IEEE 802.11 folosit de conexiune, precum Wi-Fi 5 (802.11ac) sau Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'Protocolul de securitate folosit pentru protejarea conexiunii Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Dacă datele mobile sunt activate pentru abonamentul de date implicit.';

  @override
  String get glossaryCarrierName =>
      'Numele operatorului stocat în profilul SIM sau eSIM. Unele dispozitive îl pot ascunde sau lăsa gol.';

  @override
  String get glossaryDisplayName =>
      'Numele vizibil atribuit de Android acestui SIM sau eSIM, adesea numele operatorului sau o etichetă personalizată.';

  @override
  String get glossarySubscriptionId =>
      'Identificatorul numeric al Android pentru acest abonament SIM sau eSIM. Nu este un număr de telefon sau un ICCID.';

  @override
  String get glossarySimSlot =>
      'Indexul logic al slotului SIM raportat de Android pentru acest abonament. Nu corespunde neapărat tăviței SIM fizice.';

  @override
  String get glossarySimType =>
      'Dacă Android raportează acest abonament ca SIM încorporat (eSIM) sau SIM fizic. Câmpul necesită Android 9 sau mai nou.';

  @override
  String get glossaryMcc =>
      'Cod de țară mobil (MCC): un număr din trei cifre care identifică țara rețelei de origine a SIM-ului.';

  @override
  String get glossaryMnc =>
      'Cod de rețea mobil (MNC): cifre care identifică operatorul în cadrul țării.';

  @override
  String get glossaryCountryIso =>
      'Codul de țară ISO asociat SIM-ului sau înregistrării curente, precum us sau gb.';

  @override
  String get glossaryRoaming =>
      'Dacă telefonul este înregistrat acum într-o rețea din afara rețelei de origine a SIM-ului.';

  @override
  String get glossarySimState =>
      'Starea actuală a cardului SIM, precum Pregătit, PIN necesar sau Absent.';

  @override
  String get glossaryDataNetworkType =>
      'Tehnologia de rețea mobilă folosită acum pentru date, precum LTE sau 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'Tehnologia de rețea mobilă folosită acum pentru apeluri vocale, precum LTE sau 5G NR.';

  @override
  String get glossaryDataState =>
      'Starea actuală a conexiunii de date mobile, precum Conectat, Se conectează sau Deconectat.';

  @override
  String get glossarySignalLevel =>
      'Nivelul general al intensității semnalului raportat de Android, de obicei de la 0 (niciunul) la 4 (puternic).';

  @override
  String get glossaryBluetoothSupported =>
      'Dacă acest dispozitiv are hardware și suport Bluetooth.';

  @override
  String get glossaryBluetoothEnabled => 'Dacă radioul Bluetooth este pornit.';

  @override
  String get glossaryDeviceName => 'Numele raportat de dispozitivul Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'Tipul radioului Bluetooth: Clasic (BR/EDR), Low Energy (BLE) sau mod dual (ambele).';

  @override
  String get glossaryProfile =>
      'Profilul Bluetooth folosit de acest dispozitiv conectat, care descrie tipul de serviciu oferit.';

  @override
  String get glossaryLocationServices =>
      'Dacă întrerupătorul de Locație al sistemului Android este pornit.';

  @override
  String get glossaryGpsProvider =>
      'Furnizorul de locație GPS folosește semnale satelitare pentru o poziție precisă.';

  @override
  String get glossaryNetworkProvider =>
      'Furnizorul de locație pe rețea este activ. Estimează poziția din semnale Wi-Fi și celulare.';

  @override
  String get glossaryPassiveProvider =>
      'Furnizorul de locație pasiv primește actualizări de locație de la alte aplicații fără a cere propria locație.';

  @override
  String get glossaryEnabledProviders =>
      'Furnizorii de locație cărora Android le permite acum să ofere informații de locație.';

  @override
  String get glossaryProvider =>
      'Furnizorul de locație care a produs această determinare, precum GPS, rețea, pasiv sau unificat.';

  @override
  String get glossaryLatitude =>
      'Latitudine în grade zecimale. Valorile pozitive sunt la nord de ecuator; cele negative, la sud.';

  @override
  String get glossaryLongitude =>
      'Longitudine în grade zecimale. Valorile pozitive sunt la est de meridianul zero; cele negative, la vest.';

  @override
  String get glossaryAccuracy =>
      'Raza estimată a preciziei orizontale, în metri. Valorile mai mici sunt mai precise.';

  @override
  String get glossaryAltitude =>
      'Altitudine față de elipsoidul de referință, în metri.';

  @override
  String get glossarySpeed => 'Viteza la sol, în metri pe secundă.';

  @override
  String get glossaryBearing =>
      'Direcția de deplasare în grade, în sensul acelor de ceasornic de la nord, de la 0 la 360.';

  @override
  String get glossaryFixTime =>
      'Momentul în care a fost înregistrată determinarea locației.';

  @override
  String get glossarySatellitesVisible =>
      'Numărul de sateliți GNSS vizibili acum pentru receptor.';

  @override
  String get glossarySatellitesUsed =>
      'Numărul de sateliți vizibili folosiți pentru calcularea ultimei determinări.';

  @override
  String get glossaryConstellations =>
      'Sistemele de navigație prin satelit care contribuie la GNSS, precum GPS, GLONASS, BeiDou și Galileo, împreună cu numărul de sateliți.';

  @override
  String get glossaryIpv4Address =>
      'Adresa IPv4 publică returnată de ipify.org pentru conexiunea la internet a acestui dispozitiv, dacă este disponibilă.';

  @override
  String get glossaryIpv6Address =>
      'Adresa IPv6 publică returnată de ipify.org, dacă conexiunea acceptă IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi este o tehnologie de rețea locală fără fir folosită pentru internet și conexiuni locale.';

  @override
  String get glossaryTransportCellular =>
      'Celular folosește rețeaua radio a unui operator mobil pentru apeluri și date mobile.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet este o conexiune de rețea prin cablu, adesea prin USB-C sau o stație de andocare pe telefoane.';

  @override
  String get glossaryTransportVpn =>
      'VPN înseamnă rețea privată virtuală. Android direcționează traficul printr-un tunel securizat, iar aplicațiile văd VPN-ul ca rețea activă.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth este o tehnologie fără fir de scurtă distanță. Android o poate folosi pentru acces la rețea prin partajarea conexiunii Bluetooth sau o rețea personală.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite dispozitivelor din apropiere să comunice direct, fără punct de acces.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) este un transport fără fir de consum redus folosit pentru rețele IoT mici.';

  @override
  String get glossaryTransportUsb =>
      'Rețeaua USB transportă trafic de rețea printr-un cablu sau adaptor USB.';

  @override
  String get glossaryTransportSatellite =>
      'Rețeaua prin satelit folosește o legătură satelitară pentru conectivitate, adesea în zone izolate.';

  @override
  String get glossaryTransportThread =>
      'Thread este un protocol de rețea mesh de consum redus pentru dispozitive de casă inteligentă. Android îl poate folosi ca transport IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'Banda de 2,4 GHz ajunge mai departe și trece mai bine prin pereți, dar este mai lentă și mai aglomerată.';

  @override
  String get glossaryBand5Ghz =>
      'Banda de 5 GHz este mai rapidă decât 2,4 GHz și cu mai puține interferențe, dar are rază mai mică.';

  @override
  String get glossaryBand6Ghz =>
      'Banda de 6 GHz este folosită de Wi-Fi 6E și Wi-Fi 7. Oferă mai mult spectru și mai puțină aglomerație, cu rază mai mică.';

  @override
  String get glossaryBand60Ghz =>
      'Banda de 60 GHz (WiGig) oferă viteze foarte mari pe distanțe foarte scurte.';

  @override
  String get glossaryStandardLegacy =>
      'Standardele 802.11 vechi, dinainte de Wi-Fi 4. Sunt lente și acum depășite.';

  @override
  String get glossaryStandard11n =>
      '802.11n este Wi-Fi 4. A introdus MIMO și funcționează pe 2,4 GHz și 5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac este Wi-Fi 5. A adus viteze mai mari, mai ales în banda de 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax este Wi-Fi 6 sau Wi-Fi 6E. Îmbunătățește eficiența în rețelele aglomerate; 6E adaugă banda de 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad este WiGig pe 60 GHz. Este foarte rapid pe distanțe foarte scurte.';

  @override
  String get glossaryStandard11be =>
      '802.11be este Wi-Fi 7. Oferă viteze mai mari și latență mai mică folosind 2,4, 5 și 6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'O rețea Wi-Fi deschisă nu are criptare sau parolă, așa că dispozitivele din apropiere pot observa traficul.';

  @override
  String get glossarySecurityWep =>
      'WEP este un standard de criptare Wi-Fi depășit și nesigur, ușor de spart.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK folosește o parolă partajată. WPA2 este mai puternic decât WPA original.';

  @override
  String get glossarySecurityEap =>
      'Wi-Fi enterprise folosește EAP (Extensible Authentication Protocol) cu un server de autentificare sau certificat în locul unei singure parole partajate.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal folosește SAE (Simultaneous Authentication of Equals) pentru a proteja parolele împotriva ghicirii offline.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) criptează traficul într-o rețea Wi-Fi deschisă fără a cere o parolă partajată.';

  @override
  String get glossarySecurityOsen =>
      'OSEN este un mod de securitate Hotspot 2.0 pentru rețelele Wi-Fi deschise ale operatorilor mobili.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK este un standard chinezesc de securitate WLAN care folosește o cheie prepartajată.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert este un standard chinezesc de securitate WLAN care folosește certificate.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise folosește autentificare EAP cu criptografie mai puternică pentru rețelele de afaceri.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192 biți este un mod WPA3-Enterprise cu putere criptografică de 192 de biți.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) versiunile 1 și 2 permit roaming automat securizat între hotspoturile participante.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint versiunea 3 adaugă funcții suplimentare de securitate și confidențialitate pentru roaming automat între hotspoturi.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, Device Provisioning Protocol) configurează dispozitivele Wi-Fi în siguranță cu un cod QR sau NFC.';

  @override
  String get glossarySimTypeEsim =>
      'Un eSIM este un cip SIM încorporat și reprogramabil, construit în dispozitiv. Profilele operatorului sunt descărcate în loc să se schimbe un card.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Un SIM fizic este un card detașabil care stochează abonamentul operatorului.';

  @override
  String get glossarySimStateAbsent =>
      'Nu a fost detectat niciun card SIM în acel slot.';

  @override
  String get glossarySimStatePinRequired =>
      'SIM-ul este blocat și necesită PIN-ul SIM pentru deblocare.';

  @override
  String get glossarySimStatePukRequired =>
      'SIM-ul s-a blocat după prea multe încercări greșite de PIN și necesită codul PUK al operatorului.';

  @override
  String get glossarySimStateNetworkLocked =>
      'SIM-ul este blocat pe o anumită rețea a unui operator.';

  @override
  String get glossarySimStateReady => 'SIM-ul este pregătit de utilizare.';

  @override
  String get glossarySimStateNotReady =>
      'SIM-ul este prezent, dar încă nepregătit, de exemplu în timpul inițializării.';

  @override
  String get glossarySimStatePermDisabled =>
      'SIM-ul este dezactivat permanent de operator sau de sistem.';

  @override
  String get glossarySimStateCardIoError =>
      'Telefonul nu a putut comunica cu cardul SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'SIM-ul este restricționat de politica operatorului.';

  @override
  String get glossaryDataStateDisconnected =>
      'Nu există o conexiune de date mobile activă.';

  @override
  String get glossaryDataStateConnecting =>
      'Telefonul stabilește o conexiune de date mobile.';

  @override
  String get glossaryDataStateConnected =>
      'Conexiunea de date mobile este activă.';

  @override
  String get glossaryDataStateSuspended =>
      'Conexiunea de date mobile este suspendată temporar.';

  @override
  String get glossaryDataStateDisconnecting =>
      'Telefonul închide conexiunea de date mobile.';

  @override
  String get glossaryDataStateHandover =>
      'Conexiunea de date mobile trece între tehnologii de rețea sau celule.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) este standardul celular de generația a cincea, cu viteze mai mari și latență mai mică decât 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) este standardul celular de generația a patra (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ este o tehnologie de date 3G evoluată, mai rapidă decât HSPA de bază.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) este o tehnologie de date mobile 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) adaugă descărcări mai rapide rețelelor UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) adaugă încărcări mai rapide rețelelor UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) este un standard celular 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA este un standard celular 3G folosit mai ales în China.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized revizia B) este un standard de date CDMA 3G mai rapid.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized revizia A) este un standard de date CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized revizia 0) este un standard de date CDMA 3G timpuriu.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) este o tehnologie CDMA/EVDO care interoperază cu LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN este Interworking WLAN, folosit pentru servicii celulare precum apelurile Wi-Fi printr-o conexiune Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) este un standard celular mai vechi 2G/3G.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) este o tehnologie de date 2,5G peste GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) este o tehnologie de date 2G timpurie.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) este un standard celular 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) este o tehnologie radio trunked și celulară mai veche.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT este CDMA2000 1x, o tehnologie de date CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Classic (BR/EDR) este folosit pentru profiluri audio și de date mai vechi.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) este optimizat pentru dispozitive cu consum redus, precum senzori și dispozitive purtabile.';

  @override
  String get glossaryDeviceTypeDual =>
      'Un dispozitiv Bluetooth în mod dual acceptă atât Bluetooth Classic, cât și Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'Profilul Headset transportă semnalul audio și microfonul căștii.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) transmite audio stereo de calitate superioară către căști sau boxe.';

  @override
  String get glossaryProfileHealth =>
      'Profilul Health este folosit de dispozitivele medicale Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) este protocolul de schimb de date pentru dispozitivele Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'Dispozitivul acționează ca server GATT, oferind date Bluetooth Low Energy altui dispozitiv.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) este folosit de tastaturi, șoareci, controllere de joc și dispozitive similare.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) permite unei mașini sau altui dispozitiv să folosească SIM-ul telefonului pentru apeluri.';

  @override
  String get glossaryConstellationGps =>
      'GPS este sistemul global de poziționare al Statelor Unite.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS este sistemul rusesc de navigație prin satelit.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou este sistemul chinezesc de navigație prin satelit.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo este sistemul de navigație prin satelit al Uniunii Europene.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS este sistemul japonez Quasi-Zenith, care îmbunătățește acoperirea GPS în Japonia și Asia-Pacific.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (Satellite Based Augmentation System) îmbunătățește precizia poziționării folosind sateliți geostaționari.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC este sistemul regional de navigație prin satelit al Indiei (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'O altă constelație de navigație prin satelit care nu este listată separat.';

  @override
  String get glossaryUnknown =>
      'Android nu a putut determina această valoare sau nu recunoaște valoarea raportată.';

  @override
  String get glossaryFusedProvider =>
      'Furnizorul de locație unificat combină semnale GPS, Wi-Fi, celulare și de la senzori pentru a estima poziția eficient.';

  @override
  String get glossaryAndroidVersion =>
      'Versiunea Android raportată de acest dispozitiv. Versiunile noi expun mai multe date, dar regulile de permisiuni și cele ale producătorilor variază în continuare.';

  @override
  String get glossaryApiLevel =>
      'Nivelul numeric de API Android; de exemplu, 24 înseamnă Android 7.0, iar 35 înseamnă Android 15.';

  @override
  String get glossarySecurityPatch =>
      'Data patch-ului de securitate Android. Un patch vechi poate explica un comportament restricționat sau diferit.';

  @override
  String get glossaryWifiHardware =>
      'Dacă acest dispozitiv are hardware Wi-Fi. Când valoarea este Nu, rândurile Wi-Fi rămân Indisponibil.';

  @override
  String get glossaryTelephonyHardware =>
      'Dacă acest dispozitiv are hardware de telefonie celulară. Când valoarea este Nu, rândurile SIM și date mobile rămân Indisponibil.';

  @override
  String get glossaryBluetoothHardware =>
      'Dacă acest dispozitiv are hardware Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Dacă acest dispozitiv are hardware GPS (poziționare prin satelit).';

  @override
  String get glossaryEsimCapable =>
      'Dacă acest dispozitiv are un cip eSIM activat. Verificarea necesită Android 9 sau mai nou și nu citește niciodată EID-ul sau un identificator de profil.';

  @override
  String get glossaryDownstreamBandwidth =>
      'Lățimea de bandă descendentă (descărcare) estimată de Android pentru această rețea, în kilobits pe secundă. Este o estimare, nu un test de viteză.';

  @override
  String get glossaryUpstreamBandwidth =>
      'Lățimea de bandă ascendentă (încărcare) estimată de Android pentru această rețea, în kilobits pe secundă. Este o estimare, nu un test de viteză.';

  @override
  String get glossaryAverageCn0 =>
      'Densitatea medie purtătoare-zgomot (C/N0) a sateliților vizibili, în dB-Hz. Valorile mai mari indică un semnal mai curat.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'C/N0 mediu pentru fiecare constelație de sateliți. Valorile mai mari indică un semnal mai curat pentru acel sistem.';

  @override
  String get glossaryMockLocation =>
      'Dacă această locație a venit de la o aplicație de locație simulată în loc de hardware real. Locațiile simulate sunt utile pentru testare, dar nu sunt o poziție reală.';
}
