// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Última actualización: $time';
  }

  @override
  String get loadFailed => 'No se pudo leer la información del dispositivo.';

  @override
  String get notAvailable => 'No disponible';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get grantPermission => 'Conceder permiso';

  @override
  String get openAppSettings => 'Abrir ajustes';

  @override
  String get refreshAction => 'Actualizar';

  @override
  String get overviewTitle => 'Resumen';

  @override
  String get addressesTitle => 'Interfaces, IP y DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Red móvil y SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Ubicación y GPS';

  @override
  String get externalIpTitle => 'IP externa';

  @override
  String get airplaneModeLabel => 'Modo avión';

  @override
  String get dataSaverLabel => 'Ahorro de datos';

  @override
  String get defaultNetworkLabel => 'Red predeterminada';

  @override
  String get defaultDataSubscriptionLabel =>
      'Suscripción predeterminada para datos móviles';

  @override
  String get defaultDataSimLabel => 'SIM predeterminada para datos móviles';

  @override
  String get androidVersionLabel => 'Versión de Android';

  @override
  String get apiLevelLabel => 'Nivel de API';

  @override
  String get securityPatchLabel => 'Parche de seguridad';

  @override
  String get deviceFeaturesGroupTitle => 'Funciones del dispositivo';

  @override
  String get wifiHardwareLabel => 'Hardware Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Hardware de telefonía móvil';

  @override
  String get bluetoothHardwareLabel => 'Hardware Bluetooth';

  @override
  String get gpsHardwareLabel => 'Hardware GPS';

  @override
  String get esimCapableLabel => 'Compatible con eSIM';

  @override
  String get noActiveNetwork => 'No hay red activa';

  @override
  String subscriptionIdValue(int id) {
    return 'Suscripción $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Ranura SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Red activa $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Dispositivo $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Red predeterminada';

  @override
  String get networkInterfacesGroupTitle => 'Interfaces de red';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Interfaces de red ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Interfaces de red inactivas ($count)';
  }

  @override
  String get transportsLabel => 'Tipos de transporte';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Red móvil';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'Red de área personal de bajo consumo (LoWPAN)';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satélite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacidad de acceso a internet';

  @override
  String get validatedCapabilityLabel => 'Acceso a internet verificado';

  @override
  String get captivePortalLabel => 'Portal cautivo';

  @override
  String get meteredLabel => 'Red de uso medido';

  @override
  String get interfaceNameLabel => 'Interfaz';

  @override
  String get linkAddressesLabel => 'Direcciones locales';

  @override
  String get routesLabel => 'Rutas';

  @override
  String get dnsServersLabel => 'Servidores DNS';

  @override
  String get searchDomainsLabel => 'Dominios de búsqueda';

  @override
  String get privateDnsLabel => 'DNS privado activo';

  @override
  String get privateDnsHostnameLabel => 'Nombre de host del DNS privado';

  @override
  String get httpProxyLabel => 'Proxy HTTP';

  @override
  String get downstreamBandwidthLabel => 'Ancho de banda de bajada (kbps)';

  @override
  String get upstreamBandwidthLabel => 'Ancho de banda de subida (kbps)';

  @override
  String get interfaceUpLabel => 'Activa';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Direcciones';

  @override
  String get noInterfaces => 'No hay interfaces disponibles';

  @override
  String get wifiEnabledLabel => 'Wi-Fi activado';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Intensidad de señal (dBm)';

  @override
  String get linkSpeedLabel => 'Velocidad de enlace (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'Velocidad de enlace de recepción (Mbps)';

  @override
  String get transmitLinkSpeedLabel =>
      'Velocidad de enlace de transmisión (Mbps)';

  @override
  String get frequencyLabel => 'Frecuencia (MHz)';

  @override
  String get channelLabel => 'Canal';

  @override
  String get bandLabel => 'Banda';

  @override
  String get wifiStandardLabel => 'Estándar Wi-Fi';

  @override
  String get securityTypeLabel => 'Seguridad';

  @override
  String get wifiBand24Ghz => '2,4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 heredado';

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
  String get wifiSecurityOpen => 'Abierta';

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
  String get wifiSecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise de 192 bits';

  @override
  String get wifiSecurityPasspointR1R2 => 'Passpoint R1/R2';

  @override
  String get wifiSecurityPasspointR3 => 'Passpoint R3';

  @override
  String get wifiSecurityDpp => 'Wi-Fi Easy Connect (DPP)';

  @override
  String get wifiPermissionRationale =>
      'Se necesita permiso de ubicación para leer los detalles de la conexión Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'Los servicios de ubicación están desactivados; Android puede ocultar el nombre de la red.';

  @override
  String get wifiPreciseLocationMessage =>
      'Se necesita permiso de ubicación precisa para consultar el nombre de la red Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Datos móviles activados';

  @override
  String get carrierNameLabel => 'Operador';

  @override
  String get displayNameLabel => 'Nombre visible';

  @override
  String get subscriptionIdLabel => 'ID de suscripción';

  @override
  String get simSlotLabel => 'Ranura SIM';

  @override
  String get simTypeLabel => 'Tipo de SIM';

  @override
  String get mobileCountryCodeLabel => 'Código del país de la red móvil (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Código de red móvil (MNC)';

  @override
  String get countryIsoLabel => 'Código de país';

  @override
  String get roamingLabel => 'Itinerancia';

  @override
  String get simStateLabel => 'Estado de la SIM';

  @override
  String get dataNetworkTypeLabel => 'Tipo de red de datos';

  @override
  String get voiceNetworkTypeLabel => 'Tipo de red de voz';

  @override
  String get dataStateLabel => 'Estado de la conexión de datos';

  @override
  String get signalLevelLabel => 'Nivel de señal';

  @override
  String get signalDbmLabel => 'Intensidad de señal (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensidades de señal';

  @override
  String get noSims => 'No hay información de SIM disponible';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM física';

  @override
  String get simStateAbsent => 'Ausente';

  @override
  String get simStatePinRequired => 'PIN necesario';

  @override
  String get simStatePukRequired => 'PUK necesario';

  @override
  String get simStateNetworkLocked => 'Bloqueo de operador';

  @override
  String get simStateReady => 'Lista';

  @override
  String get simStateNotReady => 'Aún no está lista';

  @override
  String get simStatePermDisabled => 'Deshabilitada permanentemente';

  @override
  String get simStateCardIoError => 'Error de E/S de la tarjeta';

  @override
  String get simStateCardRestricted => 'Tarjeta restringida';

  @override
  String get simStateUnknown => 'Desconocida';

  @override
  String get dataStateDisconnected => 'Desconectado';

  @override
  String get dataStateConnecting => 'Conectando';

  @override
  String get dataStateConnected => 'Conectado';

  @override
  String get dataStateSuspended => 'Suspendido';

  @override
  String get dataStateDisconnecting => 'Desconectando';

  @override
  String get dataStateHandoverInProgress => 'Traspaso de conexión en curso';

  @override
  String get dataStateUnknown => 'Desconocido';

  @override
  String get phonePermissionRationale =>
      'Se necesita permiso para consultar el estado del teléfono y obtener información de la SIM y la red móvil.';

  @override
  String get bluetoothSupportedLabel => 'Compatible con Bluetooth';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth activado';

  @override
  String get bondedDevicesGroupTitle => 'Dispositivos vinculados';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Dispositivos vinculados ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Dispositivos conectados';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Dispositivos conectados ($count)';
  }

  @override
  String get deviceNameLabel => 'Nombre';

  @override
  String get deviceTypeLabel => 'Tipo';

  @override
  String get profileLabel => 'Perfil';

  @override
  String get noBondedDevices => 'No hay dispositivos vinculados';

  @override
  String get noConnectedDevices => 'No hay dispositivos conectados';

  @override
  String get bluetoothDeviceTypeClassic => 'Clásico';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Modo dual';

  @override
  String get bluetoothDeviceTypeUnknown => 'Desconocido';

  @override
  String get bluetoothProfileHeadset => 'Auriculares';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Salud';

  @override
  String get bluetoothProfileGatt => 'GATT';

  @override
  String get bluetoothProfileGattServer => 'Servidor GATT';

  @override
  String get bluetoothProfileHidDevice => 'Dispositivo HID';

  @override
  String get bluetoothProfileSap => 'SAP';

  @override
  String get bluetoothPermissionRationale =>
      'Se necesita permiso de acceso a dispositivos cercanos para consultar los detalles de Bluetooth.';

  @override
  String get locationServicesLabel => 'Servicios de ubicación';

  @override
  String get gpsProviderLabel => 'Proveedor GPS';

  @override
  String get networkProviderLabel => 'Proveedor de red';

  @override
  String get passiveProviderLabel => 'Proveedor pasivo';

  @override
  String get fusedProviderLabel => 'Proveedor de ubicación combinada';

  @override
  String get providersLabel => 'Proveedores activados';

  @override
  String get locationFixGroupTitle => 'Últimas ubicaciones conocidas';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Últimas ubicaciones conocidas ($count)';
  }

  @override
  String get providerLabel => 'Proveedor';

  @override
  String get latitudeLabel => 'Latitud';

  @override
  String get longitudeLabel => 'Longitud';

  @override
  String get accuracyLabel => 'Precisión (m)';

  @override
  String get altitudeLabel => 'Altitud (m)';

  @override
  String get speedLabel => 'Velocidad (m/s)';

  @override
  String get bearingLabel => 'Rumbo (°)';

  @override
  String get fixTimeLabel => 'Hora de la posición';

  @override
  String get mockLocationLabel => 'Ubicación simulada';

  @override
  String get noLocationFixes => 'No hay ubicación disponible';

  @override
  String get gnssGroupTitle => 'GNSS / satélites';

  @override
  String get satellitesVisibleLabel => 'Satélites a la vista';

  @override
  String get satellitesUsedLabel => 'Usados para calcular la posición';

  @override
  String get constellationsLabel => 'Constelaciones';

  @override
  String get averageCn0Label => 'Señal media (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label =>
      'Señal por constelación (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'Desconocida';

  @override
  String get constellationOther => 'Otra';

  @override
  String get locationPermissionRationale =>
      'Se necesita permiso de ubicación para consultar la posición del dispositivo.';

  @override
  String get preciseLocationRationale =>
      'Se necesita permiso de ubicación precisa para consultar los datos de los satélites GNSS.';

  @override
  String get externalIpDescription =>
      'La IP externa no se consulta automáticamente. Pulsa el botón para consultar las direcciones públicas IPv4 e IPv6 mediante ipify.org. Este servicio recibirá tu dirección IP.';

  @override
  String get externalIpProviderNote =>
      'Servicio: ipify.org (HTTPS, solo a petición)';

  @override
  String get checkExternalIpButton => 'Comprobar IP externa';

  @override
  String get checkingExternalIp => 'Comprobando IP externa…';

  @override
  String get ipv4AddressLabel => 'Dirección IPv4';

  @override
  String get ipv6AddressLabel => 'Dirección IPv6';

  @override
  String get externalIpNotChecked => 'Aún no comprobada';

  @override
  String get externalIpLookupFailed => 'La solicitud falló';

  @override
  String get externalIpNoIpv6 =>
      'No disponible: no hay conexión IPv6 o se produjo un error en la solicitud.';

  @override
  String get appearanceTitle => 'Apariencia';

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDirectionNote =>
      'Los idiomas que se escriben de derecha a izquierda invierten la dirección del diseño.';

  @override
  String versionValue(String version) {
    return 'Versión $version';
  }

  @override
  String get close => 'Cerrar';

  @override
  String get glossaryAirplaneMode =>
      'El modo avión desactiva las radios Wi-Fi, móvil y Bluetooth, de modo que el teléfono no puede conectarse a redes hasta que se desactiva.';

  @override
  String get glossaryDataSaver =>
      'El Ahorro de datos de Android limita el uso de datos móviles en segundo plano de las aplicaciones, salvo que se les permita acceso sin restricciones.';

  @override
  String get glossaryDefaultNetwork =>
      'La red que Android prefiere actualmente para el tráfico de internet, como Wi-Fi o datos móviles. El valor muestra sus tipos de transporte.';

  @override
  String get glossaryDefaultDataSubscription =>
      'El ID de suscripción que Android usa para datos móviles de forma predeterminada, normalmente la SIM o eSIM seleccionada.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifica la SIM o eSIM que Android usa de forma predeterminada para los datos móviles. En la sección «Resumen» se muestra el nombre de esa SIM; aquí se indica si esta suscripción es la predeterminada.';

  @override
  String get glossaryTransports =>
      'Los tipos de enlace de red utilizados, como Wi-Fi, red móvil, Ethernet, VPN o Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Indica si Android considera que esta red puede acceder a internet.';

  @override
  String get glossaryValidatedInternet =>
      'Indica si Android ha comprobado que esta red dispone de acceso efectivo a internet.';

  @override
  String get glossaryCaptivePortal =>
      'Si esta red está detrás de un portal cautivo, como una página de inicio de sesión de hotel o cafetería.';

  @override
  String get glossaryMetered =>
      'Indica si la red se considera de uso medido, es decir, si el consumo de datos puede computar para un límite o generar cargos adicionales.';

  @override
  String get glossaryInterfaceName =>
      'La interfaz de red del sistema utilizada para esta conexión, como wlan0 para Wi-Fi o rmnet0 para la red móvil.';

  @override
  String get glossaryLocalAddresses =>
      'Las direcciones IP y longitudes de prefijo asignadas a este dispositivo en la red, en notación CIDR como 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Entradas de la tabla de rutas de esta red. Cada línea muestra un destino, la puerta de enlace por la que pasan los paquetes (con una flecha) y la interfaz de salida entre corchetes.';

  @override
  String get glossaryDnsServers =>
      'Los servidores del sistema de nombres de dominio (DNS) que convierten nombres de host en direcciones IP.';

  @override
  String get glossarySearchDomains =>
      'Sufijos de dominio que Android añade cuando usas un nombre de host corto en esta red.';

  @override
  String get glossaryPrivateDnsActive =>
      'Si el DNS privado de Android (DNS sobre TLS) está activo en esta red.';

  @override
  String get glossaryPrivateDnsHostname =>
      'El nombre de host del servidor DNS privado, si Android usa uno.';

  @override
  String get glossaryHttpProxy =>
      'El proxy HTTP que Android usa en esta red, si hay alguno. Una conexión directa muestra No disponible.';

  @override
  String get glossaryInterfaceUp =>
      'Si la interfaz de red está activa y puede transmitir tráfico.';

  @override
  String get glossaryMtu =>
      'Unidad máxima de transmisión (MTU): el mayor tamaño de paquete IP que la interfaz puede enviar sin fragmentación, en bytes.';

  @override
  String get glossaryInterfaceAddresses =>
      'Las direcciones IP asignadas actualmente a esta interfaz de red.';

  @override
  String get glossaryWifiEnabled => 'Si la radio Wi-Fi está encendida.';

  @override
  String get glossarySsid =>
      'SSID es el nombre de la red Wi-Fi. Android puede ocultarlo sin permiso de ubicación o cuando los servicios de ubicación están desactivados.';

  @override
  String get glossaryWifiSignalStrength =>
      'Intensidad de señal en dBm (decibelios respecto a un milivatio). Los valores cercanos a 0 son más fuertes; por ejemplo, −40 dBm es más fuerte que −80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'La velocidad de enlace Wi-Fi actual entre el teléfono y el punto de acceso, en megabits por segundo.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'La velocidad actual de recepción (descarga) del enlace Wi-Fi, en megabits por segundo.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'La velocidad actual de transmisión (subida) del enlace Wi-Fi, en megabits por segundo.';

  @override
  String get glossaryFrequency =>
      'La frecuencia central del canal Wi-Fi, en megahercios (MHz).';

  @override
  String get glossaryChannel =>
      'El número de canal Wi-Fi dentro de su banda de frecuencia.';

  @override
  String get glossaryBand =>
      'La banda de frecuencia Wi-Fi en uso, como 2,4 GHz, 5 GHz, 6 GHz o 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'La generación Wi-Fi o estándar IEEE 802.11 que usa la conexión, como Wi-Fi 5 (802.11ac) o Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'El protocolo de seguridad usado para proteger la conexión Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Indica si los datos móviles están activados para la suscripción predeterminada de datos móviles.';

  @override
  String get glossaryCarrierName =>
      'El nombre del operador guardado en el perfil de SIM o eSIM. Algunos dispositivos pueden ocultarlo o dejarlo vacío.';

  @override
  String get glossaryDisplayName =>
      'El nombre visible que Android asigna a esta SIM o eSIM, a menudo el del operador o una etiqueta personalizada.';

  @override
  String get glossarySubscriptionId =>
      'El identificador numérico de Android para esta suscripción de SIM o eSIM. No es un número de teléfono ni un ICCID.';

  @override
  String get glossarySimSlot =>
      'El índice lógico de la ranura SIM que Android indica para esta suscripción. No tiene por qué coincidir con la bandeja física de la tarjeta SIM.';

  @override
  String get glossarySimType =>
      'Si Android informa que esta suscripción es una SIM integrada (eSIM) o una SIM física. Este campo requiere Android 9 o posterior.';

  @override
  String get glossaryMcc =>
      'Código del país de la red móvil (MCC): número de tres cifras que identifica el país de la red de origen de la SIM.';

  @override
  String get glossaryMnc =>
      'Código de red móvil (MNC): cifras que identifican al operador dentro del país.';

  @override
  String get glossaryCountryIso =>
      'El código de país ISO asociado a la SIM o al registro actual, como us o gb.';

  @override
  String get glossaryRoaming =>
      'Si el teléfono está registrado actualmente en una red fuera de la red de origen de la SIM.';

  @override
  String get glossarySimState =>
      'El estado actual de la tarjeta SIM, como Lista, PIN necesario o Ausente.';

  @override
  String get glossaryDataNetworkType =>
      'La tecnología de red móvil usada actualmente para datos, como LTE o 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'La tecnología de red móvil usada actualmente para llamadas de voz, como LTE o 5G NR.';

  @override
  String get glossaryDataState =>
      'El estado actual de la conexión de datos móviles, como Conectado, Conectando o Desconectado.';

  @override
  String get glossarySignalLevel =>
      'El nivel general de intensidad de señal de Android, normalmente de 0 (ninguna) a 4 (fuerte).';

  @override
  String get glossaryBluetoothSupported =>
      'Si este dispositivo tiene hardware y soporte Bluetooth.';

  @override
  String get glossaryBluetoothEnabled =>
      'Si la radio Bluetooth está encendida.';

  @override
  String get glossaryDeviceName =>
      'El nombre que informa el dispositivo Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'El tipo de radio Bluetooth: Clásico (BR/EDR), Low Energy (BLE) o modo dual (ambos).';

  @override
  String get glossaryProfile =>
      'El perfil Bluetooth que usa este dispositivo conectado, que describe el tipo de servicio que ofrece.';

  @override
  String get glossaryLocationServices =>
      'Indica si los servicios de ubicación están activados en los ajustes de Android.';

  @override
  String get glossaryGpsProvider =>
      'El proveedor de ubicación GPS utiliza señales de satélite para determinar la posición con precisión.';

  @override
  String get glossaryNetworkProvider =>
      'El proveedor de ubicación de red está activado. Estima la posición a partir de señales Wi-Fi y móviles.';

  @override
  String get glossaryPassiveProvider =>
      'El proveedor de ubicación pasivo recibe actualizaciones de ubicación de otras aplicaciones sin solicitar las suyas.';

  @override
  String get glossaryEnabledProviders =>
      'Los proveedores de ubicación que Android autoriza actualmente a suministrar información de ubicación.';

  @override
  String get glossaryProvider =>
      'El proveedor de ubicación que determinó esta posición, como GPS, red, pasivo o de ubicación combinada.';

  @override
  String get glossaryLatitude =>
      'Latitud en grados decimales. Los valores positivos están al norte del ecuador; los negativos, al sur.';

  @override
  String get glossaryLongitude =>
      'Longitud en grados decimales. Los valores positivos están al este del meridiano de Greenwich; los negativos, al oeste.';

  @override
  String get glossaryAccuracy =>
      'Radio estimado de incertidumbre horizontal, en metros. Cuanto menor es el valor, mayor es la precisión.';

  @override
  String get glossaryAltitude =>
      'Altitud sobre el elipsoide de referencia en metros.';

  @override
  String get glossarySpeed => 'Velocidad sobre el suelo en metros por segundo.';

  @override
  String get glossaryBearing =>
      'Dirección del movimiento en grados desde el norte, en sentido horario, de 0 a 360.';

  @override
  String get glossaryFixTime => 'La hora en que se registró la posición.';

  @override
  String get glossarySatellitesVisible =>
      'El número de satélites GNSS visibles actualmente para el receptor.';

  @override
  String get glossarySatellitesUsed =>
      'El número de satélites GNSS visibles utilizados para calcular la última posición.';

  @override
  String get glossaryConstellations =>
      'Los sistemas de navegación por satélite que contribuyen al GNSS, como GPS, GLONASS, BeiDou y Galileo, con sus recuentos de satélites.';

  @override
  String get glossaryIpv4Address =>
      'La dirección IPv4 pública devuelta por ipify.org para la conexión a internet de este dispositivo, si está disponible.';

  @override
  String get glossaryIpv6Address =>
      'La dirección IPv6 pública devuelta por ipify.org, si la conexión admite IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi es una tecnología de red local inalámbrica usada para internet y conexiones locales.';

  @override
  String get glossaryTransportCellular =>
      'La red móvil utiliza la infraestructura de radio de un operador para las llamadas y los datos móviles.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet es una conexión de red por cable, que en los teléfonos suele realizarse mediante USB-C o una base de conexión.';

  @override
  String get glossaryTransportVpn =>
      'VPN significa red privada virtual. Android dirige el tráfico por un túnel seguro y las aplicaciones ven la VPN como la red activa.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth es una tecnología inalámbrica de corto alcance. Android puede utilizarla para acceder a la red mediante el anclaje por Bluetooth o una red de área personal (PAN).';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite que dispositivos cercanos se comuniquen directamente sin punto de acceso.';

  @override
  String get glossaryTransportLowPan =>
      'LoWPAN es una red inalámbrica de área personal de bajo consumo de energía, utilizada en pequeñas redes IoT.';

  @override
  String get glossaryTransportUsb =>
      'La red USB transporta tráfico de red por un cable o adaptador USB.';

  @override
  String get glossaryTransportSatellite =>
      'La red por satélite usa un enlace satelital para la conectividad, a menudo en zonas remotas.';

  @override
  String get glossaryTransportThread =>
      'Thread es un protocolo de red en malla de bajo consumo para dispositivos del hogar inteligente. Android puede usarlo como transporte IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'La banda de 2,4 GHz llega más lejos y atraviesa mejor las paredes, pero es más lenta y está más saturada.';

  @override
  String get glossaryBand5Ghz =>
      'La banda de 5 GHz es más rápida que la de 2,4 GHz y tiene menos interferencias, pero su alcance es menor.';

  @override
  String get glossaryBand6Ghz =>
      'La banda de 6 GHz la usan Wi-Fi 6E y Wi-Fi 7. Ofrece más espectro y menos congestión, con menos alcance.';

  @override
  String get glossaryBand60Ghz =>
      'La banda de 60 GHz (WiGig) ofrece velocidades muy altas en distancias muy cortas.';

  @override
  String get glossaryStandardLegacy =>
      'Estándares 802.11 anteriores a Wi-Fi 4. Son lentos y están obsoletos.';

  @override
  String get glossaryStandard11n =>
      '802.11n es Wi-Fi 4. Introdujo MIMO y funciona en 2,4 GHz y 5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac es Wi-Fi 5. Trajo velocidades más altas, principalmente en la banda de 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax es Wi-Fi 6 o Wi-Fi 6E. Mejora la eficiencia en redes congestionadas; 6E añade la banda de 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad es WiGig en 60 GHz. Es muy rápido en distancias muy cortas.';

  @override
  String get glossaryStandard11be =>
      '802.11be es Wi-Fi 7. Ofrece velocidades más altas y menor latencia usando 2,4, 5 y 6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'Una red Wi-Fi abierta no tiene cifrado ni contraseña, por lo que dispositivos cercanos podrían observar el tráfico.';

  @override
  String get glossarySecurityWep =>
      'WEP es un estándar de cifrado Wi-Fi obsoleto e inseguro que se puede vulnerar fácilmente.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK utiliza una contraseña compartida. WPA2 ofrece mayor seguridad que el WPA original.';

  @override
  String get glossarySecurityEap =>
      'El Wi-Fi empresarial usa EAP (protocolo de autenticación extensible) con un servidor de inicio de sesión o certificado en lugar de una única contraseña compartida.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger las contraseñas frente a intentos de averiguarlas sin conexión.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) cifra el tráfico en una red Wi-Fi abierta sin exigir una contraseña compartida.';

  @override
  String get glossarySecurityOsen =>
      'OSEN es un modo de seguridad de Hotspot 2.0 para redes Wi-Fi abiertas de operadores móviles.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK es un estándar chino de seguridad WLAN que usa una clave precompartida.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert es un estándar chino de seguridad WLAN que usa certificados.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise utiliza la autenticación EAP con criptografía más robusta para redes empresariales.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise de 192 bits es un modo de WPA3-Enterprise que ofrece un nivel de seguridad criptográfica de 192 bits.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Las versiones 1 y 2 de Wi-Fi Passpoint (Hotspot 2.0) permiten la itinerancia automática y segura entre los puntos de acceso participantes.';

  @override
  String get glossarySecurityPasspointR3 =>
      'La versión 3 de Wi-Fi Passpoint añade funciones de seguridad y privacidad para la itinerancia automática entre puntos de acceso.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, protocolo de aprovisionamiento de dispositivos) configura dispositivos Wi-Fi de forma segura con un código QR o NFC.';

  @override
  String get glossarySimTypeEsim =>
      'Una eSIM es un chip SIM integrado y reprogramable. Los perfiles del operador se descargan en lugar de tener que cambiar la tarjeta.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Una SIM física es una tarjeta extraíble que guarda la suscripción del operador.';

  @override
  String get glossarySimStateAbsent =>
      'No se detectó ninguna tarjeta SIM en esa ranura.';

  @override
  String get glossarySimStatePinRequired =>
      'La SIM está bloqueada y necesita el PIN para desbloquearse.';

  @override
  String get glossarySimStatePukRequired =>
      'La SIM se bloqueó tras demasiados intentos de PIN incorrectos y necesita el código PUK del operador.';

  @override
  String get glossarySimStateNetworkLocked =>
      'La SIM está bloqueada para que solo pueda utilizarse en la red de un operador específico.';

  @override
  String get glossarySimStateReady => 'La SIM está lista para usarse.';

  @override
  String get glossarySimStateNotReady =>
      'La SIM está presente, pero aún no está lista, por ejemplo, mientras se inicializa.';

  @override
  String get glossarySimStatePermDisabled =>
      'La SIM está deshabilitada permanentemente por el operador o el sistema.';

  @override
  String get glossarySimStateCardIoError =>
      'El teléfono no pudo comunicarse con la tarjeta SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'La SIM está restringida por la política del operador.';

  @override
  String get glossaryDataStateDisconnected =>
      'No hay conexión de datos móviles activa.';

  @override
  String get glossaryDataStateConnecting =>
      'El teléfono está estableciendo una conexión de datos móviles.';

  @override
  String get glossaryDataStateConnected =>
      'La conexión de datos móviles está activa.';

  @override
  String get glossaryDataStateSuspended =>
      'La conexión de datos móviles está suspendida temporalmente.';

  @override
  String get glossaryDataStateDisconnecting =>
      'El teléfono está cerrando la conexión de datos móviles.';

  @override
  String get glossaryDataStateHandover =>
      'La conexión de datos móviles se está transfiriendo entre distintas tecnologías de red o celdas.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) es el estándar móvil de quinta generación, con más velocidad y menos latencia que 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) es el estándar móvil de cuarta generación (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ es una tecnología de datos 3G evolucionada, más rápida que HSPA convencional.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) es una tecnología de datos móviles 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) añade descargas más rápidas a las redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) añade subidas más rápidas a las redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) es un estándar móvil 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA es un estándar móvil 3G usado principalmente en China.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized revisión B) es un estándar de datos CDMA 3G más rápido.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized revisión A) es un estándar de datos CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized, revisión 0) es una de las primeras variantes del estándar de datos CDMA 3G.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) es una tecnología CDMA/EVDO interoperable con LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN (Interworking WLAN) se utiliza para ofrecer servicios móviles, como las llamadas a través de Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) es un estándar móvil 2G/3G más antiguo.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) es una tecnología de datos móviles 2,5G sobre GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) es una de las primeras tecnologías de datos móviles 2G.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) es un estándar móvil 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) es una tecnología de radio troncalizada y móvil más antigua.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT es CDMA2000 1x, una tecnología de datos CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Clásico (BR/EDR) se usa para perfiles de audio y datos más antiguos.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) está optimizado para dispositivos de bajo consumo como sensores y wearables.';

  @override
  String get glossaryDeviceTypeDual =>
      'Un dispositivo Bluetooth de modo dual admite tanto Bluetooth Clásico como Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'El perfil de auriculares transmite el audio y las señales del micrófono.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) transmite audio estéreo de alta calidad a auriculares o altavoces.';

  @override
  String get glossaryProfileHealth =>
      'El perfil Health (Salud) lo utilizan los dispositivos médicos Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) es el protocolo de intercambio de datos de los dispositivos Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'El dispositivo actúa como servidor GATT y proporciona datos Bluetooth Low Energy a otro dispositivo.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) lo usan teclados, ratones, mandos de juego y dispositivos similares.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) permite que un coche u otro dispositivo use la SIM del teléfono para llamadas.';

  @override
  String get glossaryConstellationGps =>
      'GPS es el Sistema de Posicionamiento Global de Estados Unidos.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS es el sistema ruso de navegación por satélite.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou es el sistema chino de navegación por satélite.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo es el sistema de navegación por satélite de la Unión Europea.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS (Quasi-Zenith Satellite System) es el sistema de satélites cuasicenitales de Japón, que mejora la cobertura del GPS en Japón y en la región de Asia-Pacífico.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (Sistema de Aumentación Basado en Satélites) mejora la precisión del posicionamiento usando satélites geoestacionarios.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC es el sistema regional de navegación por satélite de la India (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Otra constelación de navegación por satélite que no se lista por separado.';

  @override
  String get glossaryUnknown =>
      'Android no pudo determinar este valor o no reconoce el valor informado.';

  @override
  String get glossaryFusedProvider =>
      'El proveedor de ubicación combinada integra señales de GPS, Wi-Fi, redes móviles y sensores para estimar la posición de forma eficiente.';

  @override
  String get glossaryAndroidVersion =>
      'La versión de Android indicada por este dispositivo. Las versiones más recientes proporcionan más datos, pero las reglas de permisos y las restricciones de los fabricantes siguen variando.';

  @override
  String get glossaryApiLevel =>
      'El nivel de API numérico de Android; por ejemplo, 24 significa Android 7.0 y 35, Android 15.';

  @override
  String get glossarySecurityPatch =>
      'La fecha del parche de seguridad de Android. Un parche antiguo puede explicar un comportamiento restringido o distinto.';

  @override
  String get glossaryWifiHardware =>
      'Indica si este dispositivo dispone de hardware Wi-Fi. Si la respuesta es «No», los campos de Wi-Fi siguen mostrando «No disponible».';

  @override
  String get glossaryTelephonyHardware =>
      'Indica si este dispositivo dispone de hardware de telefonía móvil. Si la respuesta es «No», los campos de SIM y datos móviles siguen mostrando «No disponible».';

  @override
  String get glossaryBluetoothHardware =>
      'Si este dispositivo tiene hardware Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Si este dispositivo tiene hardware GPS (posicionamiento por satélite).';

  @override
  String get glossaryEsimCapable =>
      'Si este dispositivo tiene un chip eSIM habilitado. Comprobarlo requiere Android 9 o posterior y nunca lee el EID ni un identificador de perfil.';

  @override
  String get glossaryDownstreamBandwidth =>
      'Ancho de banda de bajada (descarga) estimado por Android para esta red en kilobits por segundo. Es una estimación, no una prueba de velocidad.';

  @override
  String get glossaryUpstreamBandwidth =>
      'Ancho de banda de subida estimado por Android para esta red, en kilobits por segundo. Es una estimación, no una prueba de velocidad.';

  @override
  String get glossaryAverageCn0 =>
      'Relación media entre la potencia de la portadora y la densidad espectral de potencia del ruido (C/N0) de los satélites visibles, en dB-Hz. Los valores más altos indican una señal de mejor calidad.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'Relación C/N0 media de cada constelación de satélites. Los valores más altos indican una señal de mejor calidad para ese sistema.';

  @override
  String get glossaryMockLocation =>
      'Indica si esta ubicación procede de una aplicación de ubicación simulada en lugar de hardware real. Las ubicaciones simuladas son útiles para las pruebas, pero no representan necesariamente la ubicación real del dispositivo.';
}
