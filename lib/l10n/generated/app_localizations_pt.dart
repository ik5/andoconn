// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Última atualização: $time';
  }

  @override
  String get loadFailed =>
      'Não foi possível ler as informações do dispositivo.';

  @override
  String get notAvailable => 'Não disponível';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get grantPermission => 'Conceder permissão';

  @override
  String get openAppSettings => 'Abrir definições';

  @override
  String get refreshAction => 'Atualizar';

  @override
  String get overviewTitle => 'Visão geral';

  @override
  String get addressesTitle => 'Interfaces, IP e DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Rede móvel e SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Localização e GPS';

  @override
  String get externalIpTitle => 'IP externo';

  @override
  String get airplaneModeLabel => 'Modo de avião';

  @override
  String get dataSaverLabel => 'Poupança de dados';

  @override
  String get defaultNetworkLabel => 'Rede predefinida';

  @override
  String get defaultDataSubscriptionLabel => 'Subscrição de dados predefinida';

  @override
  String get defaultDataSimLabel => 'SIM de dados predefinido';

  @override
  String get androidVersionLabel => 'Versão do Android';

  @override
  String get apiLevelLabel => 'Nível de API';

  @override
  String get securityPatchLabel => 'Patch de segurança';

  @override
  String get deviceFeaturesGroupTitle => 'Funcionalidades do dispositivo';

  @override
  String get wifiHardwareLabel => 'Hardware Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Hardware de rede móvel';

  @override
  String get bluetoothHardwareLabel => 'Hardware Bluetooth';

  @override
  String get gpsHardwareLabel => 'Hardware GPS';

  @override
  String get esimCapableLabel => 'Compatível com eSIM';

  @override
  String get noActiveNetwork => 'Nenhuma rede ativa';

  @override
  String subscriptionIdValue(int id) {
    return 'Subscrição $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Ranura SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Rede ativa $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Dispositivo $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Rede predefinida';

  @override
  String get networkInterfacesGroupTitle => 'Interfaces de rede';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Interfaces de rede ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Interfaces de rede inativas ($count)';
  }

  @override
  String get transportsLabel => 'Transportes';

  @override
  String get transportWifi => 'Wi-Fi';

  @override
  String get transportCellular => 'Rede móvel';

  @override
  String get transportEthernet => 'Ethernet';

  @override
  String get transportVpn => 'VPN';

  @override
  String get transportBluetooth => 'Bluetooth';

  @override
  String get transportWifiAware => 'Wi-Fi Aware';

  @override
  String get transportLowPan => 'WAN de baixo consumo';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satélite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacidade de internet';

  @override
  String get validatedCapabilityLabel => 'Internet validada';

  @override
  String get captivePortalLabel => 'Portal cativo';

  @override
  String get meteredLabel => 'Rede medida';

  @override
  String get interfaceNameLabel => 'Interface';

  @override
  String get linkAddressesLabel => 'Endereços locais';

  @override
  String get routesLabel => 'Rotas';

  @override
  String get dnsServersLabel => 'Servidores DNS';

  @override
  String get searchDomainsLabel => 'Domínios de pesquisa';

  @override
  String get privateDnsLabel => 'DNS privado ativo';

  @override
  String get privateDnsHostnameLabel => 'Nome do servidor DNS privado';

  @override
  String get httpProxyLabel => 'Proxy HTTP';

  @override
  String get downstreamBandwidthLabel => 'Largura de banda de descida (kbps)';

  @override
  String get upstreamBandwidthLabel => 'Largura de banda de subida (kbps)';

  @override
  String get interfaceUpLabel => 'Ativa';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Endereços';

  @override
  String get noInterfaces => 'Nenhuma interface disponível';

  @override
  String get wifiEnabledLabel => 'Wi-Fi ativado';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Intensidade do sinal (dBm)';

  @override
  String get linkSpeedLabel => 'Velocidade da ligação (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'Velocidade de receção (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'Velocidade de transmissão (Mbps)';

  @override
  String get frequencyLabel => 'Frequência (MHz)';

  @override
  String get channelLabel => 'Canal';

  @override
  String get bandLabel => 'Banda';

  @override
  String get wifiStandardLabel => 'Norma Wi-Fi';

  @override
  String get securityTypeLabel => 'Segurança';

  @override
  String get wifiBand24Ghz => '2,4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 legado';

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
  String get wifiSecurityOpen => 'Aberta';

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
  String get wifiSecurityEapWpa3Enterprise192Bit => 'WPA3-Enterprise 192 bits';

  @override
  String get wifiSecurityPasspointR1R2 => 'Passpoint R1/R2';

  @override
  String get wifiSecurityPasspointR3 => 'Passpoint R3';

  @override
  String get wifiSecurityDpp => 'Wi-Fi Easy Connect (DPP)';

  @override
  String get wifiPermissionRationale =>
      'É necessária a permissão de localização para ler os detalhes da ligação Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'Os serviços de localização estão desligados; o Android pode ocultar o nome da rede.';

  @override
  String get wifiPreciseLocationMessage =>
      'É necessária a permissão de localização precisa para o nome da rede Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Dados móveis ativados';

  @override
  String get carrierNameLabel => 'Operador';

  @override
  String get displayNameLabel => 'Nome apresentado';

  @override
  String get subscriptionIdLabel => 'ID da subscrição';

  @override
  String get simSlotLabel => 'Ranura SIM';

  @override
  String get simTypeLabel => 'Tipo de SIM';

  @override
  String get mobileCountryCodeLabel => 'Código de país móvel (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Código de rede móvel (MNC)';

  @override
  String get countryIsoLabel => 'Código do país';

  @override
  String get roamingLabel => 'Roaming';

  @override
  String get simStateLabel => 'Estado do SIM';

  @override
  String get dataNetworkTypeLabel => 'Tipo de rede de dados';

  @override
  String get voiceNetworkTypeLabel => 'Tipo de rede de voz';

  @override
  String get dataStateLabel => 'Estado dos dados';

  @override
  String get signalLevelLabel => 'Nível do sinal';

  @override
  String get signalDbmLabel => 'Intensidade do sinal (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensidades do sinal';

  @override
  String get noSims => 'Sem informações de SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM física';

  @override
  String get simStateAbsent => 'Ausente';

  @override
  String get simStatePinRequired => 'PIN necessário';

  @override
  String get simStatePukRequired => 'PUK necessário';

  @override
  String get simStateNetworkLocked => 'Bloqueado à rede';

  @override
  String get simStateReady => 'Pronto';

  @override
  String get simStateNotReady => 'Não está pronto';

  @override
  String get simStatePermDisabled => 'Desativado permanentemente';

  @override
  String get simStateCardIoError => 'Erro de E/S do cartão';

  @override
  String get simStateCardRestricted => 'Cartão restringido';

  @override
  String get simStateUnknown => 'Desconhecido';

  @override
  String get dataStateDisconnected => 'Desligado';

  @override
  String get dataStateConnecting => 'A ligar';

  @override
  String get dataStateConnected => 'Ligado';

  @override
  String get dataStateSuspended => 'Suspenso';

  @override
  String get dataStateDisconnecting => 'A desligar';

  @override
  String get dataStateHandoverInProgress => 'Transferência em curso';

  @override
  String get dataStateUnknown => 'Desconhecido';

  @override
  String get phonePermissionRationale =>
      'É necessária a permissão de estado do telefone para os detalhes de SIM e rede móvel.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth suportado';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth ativado';

  @override
  String get bondedDevicesGroupTitle => 'Dispositivos emparelhados';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Dispositivos emparelhados ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Dispositivos ligados';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Dispositivos ligados ($count)';
  }

  @override
  String get deviceNameLabel => 'Nome';

  @override
  String get deviceTypeLabel => 'Tipo';

  @override
  String get profileLabel => 'Perfil';

  @override
  String get noBondedDevices => 'Nenhum dispositivo emparelhado';

  @override
  String get noConnectedDevices => 'Nenhum dispositivo ligado';

  @override
  String get bluetoothDeviceTypeClassic => 'Clássico';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Modo duplo';

  @override
  String get bluetoothDeviceTypeUnknown => 'Desconhecido';

  @override
  String get bluetoothProfileHeadset => 'Auscultador';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Saúde';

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
      'É necessária a permissão de dispositivos próximos para os detalhes de Bluetooth.';

  @override
  String get locationServicesLabel => 'Serviços de localização';

  @override
  String get gpsProviderLabel => 'Fornecedor GPS';

  @override
  String get networkProviderLabel => 'Fornecedor de rede';

  @override
  String get passiveProviderLabel => 'Fornecedor passivo';

  @override
  String get fusedProviderLabel => 'Fornecedor combinado';

  @override
  String get providersLabel => 'Fornecedores ativos';

  @override
  String get locationFixGroupTitle => 'Últimas localizações conhecidas';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Últimas localizações conhecidas ($count)';
  }

  @override
  String get providerLabel => 'Fornecedor';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get accuracyLabel => 'Precisão (m)';

  @override
  String get altitudeLabel => 'Altitude (m)';

  @override
  String get speedLabel => 'Velocidade (m/s)';

  @override
  String get bearingLabel => 'Direção (°)';

  @override
  String get fixTimeLabel => 'Hora da localização';

  @override
  String get mockLocationLabel => 'Localização simulada';

  @override
  String get noLocationFixes => 'Nenhuma localização disponível';

  @override
  String get gnssGroupTitle => 'GNSS / satélites';

  @override
  String get satellitesVisibleLabel => 'Satélites visíveis';

  @override
  String get satellitesUsedLabel => 'Utilizados na localização';

  @override
  String get constellationsLabel => 'Constelações';

  @override
  String get averageCn0Label => 'Sinal médio (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label =>
      'Sinal por constelação (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'Desconhecida';

  @override
  String get constellationOther => 'Outra';

  @override
  String get locationPermissionRationale =>
      'É necessária a permissão de localização para os detalhes de localização do dispositivo.';

  @override
  String get preciseLocationRationale =>
      'É necessária a permissão de localização precisa para os detalhes dos satélites GNSS.';

  @override
  String get externalIpDescription =>
      'O IP externo não é lido automaticamente. Prima o botão para consultar o ipify.org sobre os endereços IPv4 e IPv6 públicos. O ipify.org verá o seu endereço IP.';

  @override
  String get externalIpProviderNote =>
      'Serviço: ipify.org (HTTPS, apenas a pedido)';

  @override
  String get checkExternalIpButton => 'Verificar IP externo';

  @override
  String get checkingExternalIp => 'A verificar IP externo…';

  @override
  String get ipv4AddressLabel => 'Endereço IPv4';

  @override
  String get ipv6AddressLabel => 'Endereço IPv6';

  @override
  String get externalIpNotChecked => 'Ainda não verificado';

  @override
  String get externalIpLookupFailed => 'O pedido falhou';

  @override
  String get externalIpNoIpv6 =>
      'Indisponível — sem ligação IPv6 ou o pedido falhou';

  @override
  String get appearanceTitle => 'Aspeto';

  @override
  String get themeSystem => 'Predefinição do sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDirectionNote =>
      'Os idiomas da direita para a esquerda invertem a direção do esquema.';

  @override
  String versionValue(String version) {
    return 'Versão $version';
  }

  @override
  String get close => 'Fechar';

  @override
  String get glossaryAirplaneMode =>
      'O modo de avião desliga os rádios Wi-Fi, rede móvel e Bluetooth, pelo que o telefone não consegue ligar-se a redes até ser desativado.';

  @override
  String get glossaryDataSaver =>
      'A Poupança de dados do Android limita o uso de dados móveis em segundo plano pelas aplicações, a menos que lhes seja permitido acesso sem restrições.';

  @override
  String get glossaryDefaultNetwork =>
      'A rede que o Android prefere atualmente para o tráfego de internet, como Wi-Fi ou dados móveis. O valor apresenta os respetivos tipos de transporte.';

  @override
  String get glossaryDefaultDataSubscription =>
      'O ID da subscrição que o Android usa para dados móveis por predefinição, normalmente o SIM ou eSIM selecionado.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifica o SIM ou eSIM que o Android usa para dados móveis por predefinição. Na Visão geral mostra o nome desse SIM; aqui indica se esta subscrição é a predefinida.';

  @override
  String get glossaryTransports =>
      'Os tipos de ligação de rede usados por esta rede, como Wi-Fi, rede móvel, Ethernet, VPN ou Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Se o Android considera que esta rede consegue chegar à internet.';

  @override
  String get glossaryValidatedInternet =>
      'Se o Android confirmou com êxito que esta rede tem acesso real à internet.';

  @override
  String get glossaryCaptivePortal =>
      'Se esta rede está atrás de um portal cativo, como uma página de início de sessão de hotel ou café.';

  @override
  String get glossaryMetered =>
      'Se esta rede é tratada como medida, ou seja, se o uso de dados pode contar para um limite ou custar mais.';

  @override
  String get glossaryInterfaceName =>
      'A interface de rede do sistema usada nesta ligação, como wlan0 para Wi-Fi ou rmnet0 para rede móvel.';

  @override
  String get glossaryLocalAddresses =>
      'Os endereços IP e comprimentos de prefixo atribuídos a este dispositivo na rede, em notação CIDR como 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Entradas da tabela de rotas desta rede. Cada linha mostra um destino, o gateway por onde passam os pacotes (indicado por uma seta) e a interface de saída entre parênteses retos.';

  @override
  String get glossaryDnsServers =>
      'Os servidores do sistema de nomes de domínio (DNS) usados para converter nomes de anfitrião em endereços IP.';

  @override
  String get glossarySearchDomains =>
      'Sufixos de domínio que o Android acrescenta quando usa um nome de anfitrião curto nesta rede.';

  @override
  String get glossaryPrivateDnsActive =>
      'Se o DNS privado do Android (DNS sobre TLS) está ativo nesta rede.';

  @override
  String get glossaryPrivateDnsHostname =>
      'O nome do servidor DNS privado, se o Android estiver a usar um.';

  @override
  String get glossaryHttpProxy =>
      'O proxy HTTP usado pelo Android nesta rede, se existir. Uma ligação direta aparece como Não disponível.';

  @override
  String get glossaryInterfaceUp =>
      'Se a interface de rede está ativa e pode transportar tráfego.';

  @override
  String get glossaryMtu =>
      'Unidade máxima de transmissão (MTU): o maior tamanho de pacote IP que a interface pode enviar sem fragmentação, em bytes.';

  @override
  String get glossaryInterfaceAddresses =>
      'Os endereços IP atualmente atribuídos a esta interface de rede.';

  @override
  String get glossaryWifiEnabled => 'Se o rádio Wi-Fi está ligado.';

  @override
  String get glossarySsid =>
      'O SSID é o nome da rede Wi-Fi. O Android pode ocultá-lo sem permissão de localização ou quando os serviços de localização estão desligados.';

  @override
  String get glossaryWifiSignalStrength =>
      'Intensidade do sinal em dBm (decibéis em relação a um miliwatt). Valores mais próximos de 0 são mais fortes; por exemplo, −40 dBm é mais forte do que −80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'A velocidade atual da ligação Wi-Fi entre o telefone e o ponto de acesso, em megabits por segundo.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'A velocidade atual da ligação de receção (descarregamento) Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'A velocidade atual da ligação de transmissão (carregamento) Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryFrequency =>
      'A frequência central do canal Wi-Fi, em megahertz (MHz).';

  @override
  String get glossaryChannel =>
      'O número do canal Wi-Fi dentro da sua banda de frequência.';

  @override
  String get glossaryBand =>
      'A banda de frequência Wi-Fi em uso, como 2,4 GHz, 5 GHz, 6 GHz ou 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'A geração Wi-Fi ou norma IEEE 802.11 usada pela ligação, como Wi-Fi 5 (802.11ac) ou Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'O protocolo de segurança usado para proteger a ligação Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Se os dados móveis estão ativados para a subscrição de dados predefinida.';

  @override
  String get glossaryCarrierName =>
      'O nome do operador guardado no perfil SIM ou eSIM. Alguns dispositivos podem ocultá-lo ou deixá-lo vazio.';

  @override
  String get glossaryDisplayName =>
      'O nome visível que o Android atribui a este SIM ou eSIM, muitas vezes o nome do operador ou uma etiqueta personalizada.';

  @override
  String get glossarySubscriptionId =>
      'O identificador numérico do Android para esta subscrição SIM ou eSIM. Não é um número de telefone nem um ICCID.';

  @override
  String get glossarySimSlot =>
      'O índice lógico da ranura SIM que o Android indica para esta subscrição. Não corresponde necessariamente à bandeja SIM física.';

  @override
  String get glossarySimType =>
      'Se o Android indica esta subscrição como SIM integrado (eSIM) ou SIM físico. Este campo requer Android 9 ou mais recente.';

  @override
  String get glossaryMcc =>
      'Código de país móvel (MCC): um número de três dígitos que identifica o país da rede de origem do SIM.';

  @override
  String get glossaryMnc =>
      'Código de rede móvel (MNC): dígitos que identificam o operador dentro do país.';

  @override
  String get glossaryCountryIso =>
      'O código de país ISO associado ao SIM ou ao registo atual, como us ou gb.';

  @override
  String get glossaryRoaming =>
      'Se o telefone está atualmente registado numa rede fora da rede de origem do SIM.';

  @override
  String get glossarySimState =>
      'O estado atual do cartão SIM, como Pronto, PIN necessário ou Ausente.';

  @override
  String get glossaryDataNetworkType =>
      'A tecnologia de rede móvel usada atualmente para dados, como LTE ou 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'A tecnologia de rede móvel usada atualmente para chamadas de voz, como LTE ou 5G NR.';

  @override
  String get glossaryDataState =>
      'O estado atual da ligação de dados móveis, como Ligado, A ligar ou Desligado.';

  @override
  String get glossarySignalLevel =>
      'O nível geral de intensidade do sinal indicado pelo Android, normalmente de 0 (nenhum) a 4 (forte).';

  @override
  String get glossaryBluetoothSupported =>
      'Se este dispositivo tem hardware e suporte Bluetooth.';

  @override
  String get glossaryBluetoothEnabled => 'Se o rádio Bluetooth está ligado.';

  @override
  String get glossaryDeviceName =>
      'O nome indicado pelo dispositivo Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'O tipo de rádio Bluetooth: Clássico (BR/EDR), Low Energy (BLE) ou modo duplo (ambos).';

  @override
  String get glossaryProfile =>
      'O perfil Bluetooth usado por este dispositivo ligado, que descreve o tipo de serviço que oferece.';

  @override
  String get glossaryLocationServices =>
      'Se o interruptor de Localização do sistema Android está ligado.';

  @override
  String get glossaryGpsProvider =>
      'O fornecedor de localização GPS usa sinais de satélite para uma posição precisa.';

  @override
  String get glossaryNetworkProvider =>
      'O fornecedor de localização de rede está ativo. Estima a posição a partir de sinais Wi-Fi e de rede móvel.';

  @override
  String get glossaryPassiveProvider =>
      'O fornecedor de localização passivo recebe atualizações de localização de outras aplicações sem pedir as suas próprias.';

  @override
  String get glossaryEnabledProviders =>
      'Os fornecedores de localização a que o Android permite atualmente fornecer informações de localização.';

  @override
  String get glossaryProvider =>
      'O fornecedor de localização que produziu esta posição, como GPS, rede, passivo ou combinado.';

  @override
  String get glossaryLatitude =>
      'Latitude em graus decimais. Valores positivos são a norte do equador; negativos, a sul.';

  @override
  String get glossaryLongitude =>
      'Longitude em graus decimais. Valores positivos são a leste do meridiano de Greenwich; negativos, a oeste.';

  @override
  String get glossaryAccuracy =>
      'Raio de precisão horizontal estimado em metros. Valores menores são mais precisos.';

  @override
  String get glossaryAltitude =>
      'Altitude em relação ao elipsoide de referência, em metros.';

  @override
  String get glossarySpeed =>
      'Velocidade em relação ao solo, em metros por segundo.';

  @override
  String get glossaryBearing =>
      'Direção do movimento em graus, no sentido dos ponteiros do relógio a partir do norte, de 0 a 360.';

  @override
  String get glossaryFixTime => 'A hora em que a posição foi registada.';

  @override
  String get glossarySatellitesVisible =>
      'O número de satélites GNSS atualmente visíveis para o recetor.';

  @override
  String get glossarySatellitesUsed =>
      'O número de satélites visíveis usados para calcular a última posição.';

  @override
  String get glossaryConstellations =>
      'Os sistemas de navegação por satélite que contribuem para o GNSS, como GPS, GLONASS, BeiDou e Galileo, com o número de satélites.';

  @override
  String get glossaryIpv4Address =>
      'O endereço IPv4 público devolvido pelo ipify.org para a ligação à internet deste dispositivo, se disponível.';

  @override
  String get glossaryIpv6Address =>
      'O endereço IPv6 público devolvido pelo ipify.org, se a ligação suportar IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi é uma tecnologia de rede local sem fios usada para internet e ligações locais.';

  @override
  String get glossaryTransportCellular =>
      'A rede móvel usa a rede de rádio de um operador para chamadas e dados móveis.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet é uma ligação de rede por cabo, muitas vezes através de USB-C ou de uma base nos telefones.';

  @override
  String get glossaryTransportVpn =>
      'VPN significa rede privada virtual. O Android encaminha o tráfego por um túnel seguro e as aplicações veem a VPN como a rede ativa.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth é uma tecnologia sem fios de curto alcance. O Android pode usá-la para acesso à rede através de partilha de ligação Bluetooth ou de uma rede pessoal.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite que dispositivos próximos comuniquem diretamente sem ponto de acesso.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) é um transporte sem fios de baixo consumo usado em pequenas redes IoT.';

  @override
  String get glossaryTransportUsb =>
      'A rede USB transporta tráfego de rede através de um cabo ou adaptador USB.';

  @override
  String get glossaryTransportSatellite =>
      'A rede por satélite usa uma ligação satelital para conetividade, muitas vezes em zonas remotas.';

  @override
  String get glossaryTransportThread =>
      'Thread é um protocolo de rede em malha de baixo consumo para dispositivos de casa inteligente. O Android pode usá-lo como transporte IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'A banda de 2,4 GHz chega mais longe e atravessa melhor as paredes, mas é mais lenta e mais congestionada.';

  @override
  String get glossaryBand5Ghz =>
      'A banda de 5 GHz é mais rápida do que 2,4 GHz e tem menos interferência, mas um alcance menor.';

  @override
  String get glossaryBand6Ghz =>
      'A banda de 6 GHz é usada por Wi-Fi 6E e Wi-Fi 7. Oferece mais espetro e menos congestionamento, com um alcance menor.';

  @override
  String get glossaryBand60Ghz =>
      'A banda de 60 GHz (WiGig) oferece velocidades muito elevadas em distâncias muito curtas.';

  @override
  String get glossaryStandardLegacy =>
      'Normas 802.11 antigas, anteriores ao Wi-Fi 4. São lentas e agora obsoletas.';

  @override
  String get glossaryStandard11n =>
      '802.11n é Wi-Fi 4. Introduziu o MIMO e funciona em 2,4 GHz e 5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac é Wi-Fi 5. Trouxe velocidades mais altas, principalmente na banda de 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax é Wi-Fi 6 ou Wi-Fi 6E. Melhora a eficiência em redes congestionadas; o 6E acrescenta a banda de 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad é WiGig em 60 GHz. É muito rápido em distâncias muito curtas.';

  @override
  String get glossaryStandard11be =>
      '802.11be é Wi-Fi 7. Oferece velocidades mais altas e menor latência usando 2,4, 5 e 6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'Uma rede Wi-Fi aberta não tem cifra nem palavra-passe, pelo que dispositivos próximos podem potencialmente observar o tráfego.';

  @override
  String get glossarySecurityWep =>
      'WEP é uma norma de cifra Wi-Fi obsoleta e insegura, facilmente quebrada.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK usa uma palavra-passe partilhada. WPA2 é mais forte do que o WPA original.';

  @override
  String get glossarySecurityEap =>
      'O Wi-Fi empresarial usa EAP (protocolo de autenticação extensível) com um servidor de início de sessão ou certificado em vez de uma única palavra-passe partilhada.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal usa SAE (autenticação simultânea de pares) para proteger palavras-passe contra adivinhação offline.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) cifra o tráfego numa rede Wi-Fi aberta sem exigir uma palavra-passe partilhada.';

  @override
  String get glossarySecurityOsen =>
      'OSEN é um modo de segurança Hotspot 2.0 para redes Wi-Fi abertas de operadores móveis.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK é uma norma chinesa de segurança WLAN que usa uma chave pré-partilhada.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert é uma norma chinesa de segurança WLAN que usa certificados.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise usa autenticação EAP com criptografia mais forte para redes empresariais.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192 bits é um modo WPA3-Enterprise com força criptográfica de 192 bits.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) versões 1 e 2 permitem roaming automático seguro entre hotspots participantes.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint versão 3 acrescenta funcionalidades de segurança e privacidade para roaming automático entre hotspots.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, protocolo de aprovisionamento de dispositivos) configura dispositivos Wi-Fi com segurança através de um código QR ou NFC.';

  @override
  String get glossarySimTypeEsim =>
      'Um eSIM é um chip SIM integrado e reprogramável no dispositivo. Os perfis do operador são transferidos em vez de se trocar um cartão.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Um SIM físico é um cartão removível que guarda a subscrição do operador.';

  @override
  String get glossarySimStateAbsent =>
      'Não foi detetado nenhum cartão SIM nessa ranura.';

  @override
  String get glossarySimStatePinRequired =>
      'O SIM está bloqueado e necessita do PIN para desbloquear.';

  @override
  String get glossarySimStatePukRequired =>
      'O SIM bloqueou após demasiadas tentativas de PIN erradas e necessita do código PUK do operador.';

  @override
  String get glossarySimStateNetworkLocked =>
      'O SIM está bloqueado a uma rede de operador específica.';

  @override
  String get glossarySimStateReady => 'O SIM está pronto a usar.';

  @override
  String get glossarySimStateNotReady =>
      'O SIM está presente mas ainda não está pronto, por exemplo enquanto inicializa.';

  @override
  String get glossarySimStatePermDisabled =>
      'O SIM foi desativado permanentemente pelo operador ou pelo sistema.';

  @override
  String get glossarySimStateCardIoError =>
      'O telefone não conseguiu comunicar com o cartão SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'O SIM está restringido pela política do operador.';

  @override
  String get glossaryDataStateDisconnected =>
      'Não existe uma ligação de dados móveis ativa.';

  @override
  String get glossaryDataStateConnecting =>
      'O telefone está a estabelecer uma ligação de dados móveis.';

  @override
  String get glossaryDataStateConnected =>
      'A ligação de dados móveis está ativa.';

  @override
  String get glossaryDataStateSuspended =>
      'A ligação de dados móveis está temporariamente suspensa.';

  @override
  String get glossaryDataStateDisconnecting =>
      'O telefone está a encerrar a ligação de dados móveis.';

  @override
  String get glossaryDataStateHandover =>
      'A ligação de dados móveis está a passar entre tecnologias de rede ou células.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) é a norma móvel de quinta geração, com velocidades mais altas e menor latência do que 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) é a norma móvel de quarta geração (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ é uma tecnologia de dados 3G evoluída, mais rápida do que o HSPA básico.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) é uma tecnologia de dados móveis 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) acrescenta descarregamentos mais rápidos às redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) acrescenta carregamentos mais rápidos às redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) é uma norma móvel 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA é uma norma móvel 3G usada principalmente na China.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized revisão B) é uma norma de dados CDMA 3G mais rápida.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized revisão A) é uma norma de dados CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized revisão 0) é uma norma de dados CDMA 3G inicial.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) é uma tecnologia CDMA/EVDO que interopera com LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN é Interworking WLAN, usado para serviços móveis como chamadas Wi-Fi através de uma ligação Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) é uma norma móvel 2G/3G mais antiga.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) é uma tecnologia de dados 2,5G sobre GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) é uma tecnologia de dados 2G inicial.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) é uma norma móvel 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) é uma tecnologia de rádio troncalizada e móvel mais antiga.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT é CDMA2000 1x, uma tecnologia de dados CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Clássico (BR/EDR) é usado em perfis de áudio e dados mais antigos.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) é otimizado para dispositivos de baixo consumo, como sensores e wearables.';

  @override
  String get glossaryDeviceTypeDual =>
      'Um dispositivo Bluetooth de modo duplo suporta tanto Bluetooth Clássico como Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'O perfil Auscultador transporta áudio de auscultador e sinais de microfone.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) transmite áudio estéreo de alta qualidade para auscultadores ou colunas.';

  @override
  String get glossaryProfileHealth =>
      'O perfil Saúde é usado por dispositivos médicos Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) é o protocolo de troca de dados dos dispositivos Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'O dispositivo atua como servidor GATT, fornecendo dados Bluetooth Low Energy a outro dispositivo.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) é usado por teclados, ratos, comandos de jogos e dispositivos semelhantes.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) permite que um automóvel ou outro dispositivo use o SIM do telefone para chamadas.';

  @override
  String get glossaryConstellationGps =>
      'GPS é o Sistema de Posicionamento Global dos Estados Unidos.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS é o sistema russo de navegação por satélite.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou é o sistema chinês de navegação por satélite.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo é o sistema de navegação por satélite da União Europeia.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS é o sistema japonês Quasi-Zenith, que melhora a cobertura GPS no Japão e na Ásia-Pacífico.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (Satellite Based Augmentation System) melhora a precisão do posicionamento usando satélites geoestacionários.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC é o sistema regional de navegação por satélite da Índia (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Outra constelação de navegação por satélite que não está listada separadamente.';

  @override
  String get glossaryUnknown =>
      'O Android não conseguiu determinar este valor ou não reconhece o valor indicado.';

  @override
  String get glossaryFusedProvider =>
      'O fornecedor de localização combinado junta sinais GPS, Wi-Fi, de rede móvel e de sensores para estimar a posição de forma eficiente.';

  @override
  String get glossaryAndroidVersion =>
      'A versão do Android indicada por este dispositivo. Versões mais recentes expõem mais dados, mas as regras de permissões e dos fabricantes continuam a variar.';

  @override
  String get glossaryApiLevel =>
      'O nível numérico de API do Android; por exemplo, 24 significa Android 7.0 e 35 significa Android 15.';

  @override
  String get glossarySecurityPatch =>
      'A data do patch de segurança do Android. Um patch antigo pode explicar um comportamento restrito ou diferente.';

  @override
  String get glossaryWifiHardware =>
      'Se este dispositivo tem hardware Wi-Fi. Quando é Não, as linhas Wi-Fi permanecem Não disponível.';

  @override
  String get glossaryTelephonyHardware =>
      'Se este dispositivo tem hardware de rede móvel. Quando é Não, as linhas SIM e de dados móveis permanecem Não disponível.';

  @override
  String get glossaryBluetoothHardware =>
      'Se este dispositivo tem hardware Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Se este dispositivo tem hardware GPS (posicionamento por satélite).';

  @override
  String get glossaryEsimCapable =>
      'Se este dispositivo tem um chip eSIM ativado. Esta verificação requer Android 9 ou mais recente e nunca lê o EID nem um identificador de perfil.';

  @override
  String get glossaryDownstreamBandwidth =>
      'A largura de banda de descida (descarregamento) estimada pelo Android para esta rede, em kilobits por segundo. É uma estimativa, não um teste de velocidade.';

  @override
  String get glossaryUpstreamBandwidth =>
      'A largura de banda de subida (carregamento) estimada pelo Android para esta rede, em kilobits por segundo. É uma estimativa, não um teste de velocidade.';

  @override
  String get glossaryAverageCn0 =>
      'Densidade média portadora-ruído (C/N0) dos satélites visíveis, em dB-Hz. Valores mais altos indicam um sinal mais limpo.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'C/N0 médio de cada constelação de satélites. Valores mais altos indicam um sinal mais limpo para esse sistema.';

  @override
  String get glossaryMockLocation =>
      'Se esta localização veio de uma aplicação de localização simulada em vez de hardware real. As localizações simuladas são úteis para testes, mas não são uma posição real.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'AndoConn';

  @override
  String lastRefreshed(String time) {
    return 'Última atualização: $time';
  }

  @override
  String get loadFailed =>
      'Não foi possível ler as informações do dispositivo.';

  @override
  String get notAvailable => 'Não disponível';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get grantPermission => 'Conceder permissão';

  @override
  String get openAppSettings => 'Abrir configurações';

  @override
  String get refreshAction => 'Atualizar';

  @override
  String get overviewTitle => 'Visão geral';

  @override
  String get addressesTitle => 'Interfaces, IP e DNS';

  @override
  String get wifiTitle => 'Wi-Fi';

  @override
  String get cellularTitle => 'Celular e SIM';

  @override
  String get bluetoothTitle => 'Bluetooth';

  @override
  String get locationTitle => 'Localização e GPS';

  @override
  String get externalIpTitle => 'IP externo';

  @override
  String get airplaneModeLabel => 'Modo avião';

  @override
  String get dataSaverLabel => 'Economia de dados';

  @override
  String get defaultNetworkLabel => 'Rede padrão';

  @override
  String get defaultDataSubscriptionLabel => 'Assinatura de dados padrão';

  @override
  String get defaultDataSimLabel => 'SIM de dados padrão';

  @override
  String get androidVersionLabel => 'Versão do Android';

  @override
  String get apiLevelLabel => 'Nível de API';

  @override
  String get securityPatchLabel => 'Atualização de segurança';

  @override
  String get deviceFeaturesGroupTitle => 'Recursos do dispositivo';

  @override
  String get wifiHardwareLabel => 'Hardware Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Hardware de telefonia celular';

  @override
  String get bluetoothHardwareLabel => 'Hardware Bluetooth';

  @override
  String get gpsHardwareLabel => 'Hardware GPS';

  @override
  String get esimCapableLabel => 'Compatível com eSIM';

  @override
  String get noActiveNetwork => 'Nenhuma rede ativa';

  @override
  String subscriptionIdValue(int id) {
    return 'Assinatura $id';
  }

  @override
  String simSlotTitle(int number) {
    return 'Slot SIM $number';
  }

  @override
  String activeNetworkTitle(int number) {
    return 'Rede ativa $number';
  }

  @override
  String deviceNumberTitle(int number) {
    return 'Dispositivo $number';
  }

  @override
  String get defaultNetworkGroupTitle => 'Rede padrão';

  @override
  String get networkInterfacesGroupTitle => 'Interfaces de rede';

  @override
  String networkInterfacesGroupTitleCount(int count) {
    return 'Interfaces de rede ($count)';
  }

  @override
  String downNetworkInterfacesGroupTitle(int count) {
    return 'Interfaces de rede inativas ($count)';
  }

  @override
  String get transportsLabel => 'Transportes';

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
  String get transportLowPan => 'WAN de baixo consumo';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satélite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacidade de internet';

  @override
  String get validatedCapabilityLabel => 'Internet validada';

  @override
  String get captivePortalLabel => 'Portal cativo';

  @override
  String get meteredLabel => 'Rede limitada';

  @override
  String get interfaceNameLabel => 'Interface';

  @override
  String get linkAddressesLabel => 'Endereços locais';

  @override
  String get routesLabel => 'Rotas';

  @override
  String get dnsServersLabel => 'Servidores DNS';

  @override
  String get searchDomainsLabel => 'Domínios de busca';

  @override
  String get privateDnsLabel => 'DNS privado ativo';

  @override
  String get privateDnsHostnameLabel => 'Nome do host DNS privado';

  @override
  String get httpProxyLabel => 'Proxy HTTP';

  @override
  String get downstreamBandwidthLabel => 'Largura de banda de download (kbps)';

  @override
  String get upstreamBandwidthLabel => 'Largura de banda de upload (kbps)';

  @override
  String get interfaceUpLabel => 'Ativa';

  @override
  String get interfaceMtuLabel => 'MTU';

  @override
  String get interfaceAddressesLabel => 'Endereços';

  @override
  String get noInterfaces => 'Nenhuma interface disponível';

  @override
  String get wifiEnabledLabel => 'Wi-Fi ativado';

  @override
  String get ssidLabel => 'SSID';

  @override
  String get signalStrengthLabel => 'Intensidade do sinal (dBm)';

  @override
  String get linkSpeedLabel => 'Velocidade do link (Mbps)';

  @override
  String get receiveLinkSpeedLabel => 'Velocidade de recebimento (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'Velocidade de envio (Mbps)';

  @override
  String get frequencyLabel => 'Frequência (MHz)';

  @override
  String get channelLabel => 'Canal';

  @override
  String get bandLabel => 'Banda';

  @override
  String get wifiStandardLabel => 'Padrão Wi-Fi';

  @override
  String get securityTypeLabel => 'Segurança';

  @override
  String get wifiBand24Ghz => '2,4 GHz';

  @override
  String get wifiBand5Ghz => '5 GHz';

  @override
  String get wifiBand6Ghz => '6 GHz';

  @override
  String get wifiBand60Ghz => '60 GHz';

  @override
  String get wifiStandardLegacy => '802.11 legado';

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
  String get wifiSecurityOpen => 'Aberta';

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
      'A permissão de localização é necessária para ler os detalhes da conexão Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'Os serviços de localização estão desativados; o Android pode ocultar o nome da rede.';

  @override
  String get wifiPreciseLocationMessage =>
      'A permissão de localização precisa é necessária para o nome da rede Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Dados móveis ativados';

  @override
  String get carrierNameLabel => 'Operadora';

  @override
  String get displayNameLabel => 'Nome de exibição';

  @override
  String get subscriptionIdLabel => 'ID da assinatura';

  @override
  String get simSlotLabel => 'Slot SIM';

  @override
  String get simTypeLabel => 'Tipo de SIM';

  @override
  String get mobileCountryCodeLabel => 'Código de país móvel (MCC)';

  @override
  String get mobileNetworkCodeLabel => 'Código de rede móvel (MNC)';

  @override
  String get countryIsoLabel => 'Código do país';

  @override
  String get roamingLabel => 'Roaming';

  @override
  String get simStateLabel => 'Status do SIM';

  @override
  String get dataNetworkTypeLabel => 'Tipo de rede de dados';

  @override
  String get voiceNetworkTypeLabel => 'Tipo de rede de voz';

  @override
  String get dataStateLabel => 'Status dos dados';

  @override
  String get signalLevelLabel => 'Nível do sinal';

  @override
  String get signalDbmLabel => 'Intensidade do sinal (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensidades do sinal';

  @override
  String get noSims => 'Nenhuma informação de SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM física';

  @override
  String get simStateAbsent => 'Ausente';

  @override
  String get simStatePinRequired => 'PIN necessário';

  @override
  String get simStatePukRequired => 'PUK necessário';

  @override
  String get simStateNetworkLocked => 'Bloqueado para a rede';

  @override
  String get simStateReady => 'Pronto';

  @override
  String get simStateNotReady => 'Não está pronto';

  @override
  String get simStatePermDisabled => 'Desativado permanentemente';

  @override
  String get simStateCardIoError => 'Erro de E/S do cartão';

  @override
  String get simStateCardRestricted => 'Cartão restrito';

  @override
  String get simStateUnknown => 'Desconhecido';

  @override
  String get dataStateDisconnected => 'Desconectado';

  @override
  String get dataStateConnecting => 'Conectando';

  @override
  String get dataStateConnected => 'Conectado';

  @override
  String get dataStateSuspended => 'Suspenso';

  @override
  String get dataStateDisconnecting => 'Desconectando';

  @override
  String get dataStateHandoverInProgress => 'Transferência em andamento';

  @override
  String get dataStateUnknown => 'Desconhecido';

  @override
  String get phonePermissionRationale =>
      'A permissão de estado do telefone é necessária para detalhes de SIM e celular.';

  @override
  String get bluetoothSupportedLabel => 'Bluetooth suportado';

  @override
  String get bluetoothEnabledLabel => 'Bluetooth ativado';

  @override
  String get bondedDevicesGroupTitle => 'Dispositivos pareados';

  @override
  String bondedDevicesGroupTitleCount(int count) {
    return 'Dispositivos pareados ($count)';
  }

  @override
  String get connectedDevicesGroupTitle => 'Dispositivos conectados';

  @override
  String connectedDevicesGroupTitleCount(int count) {
    return 'Dispositivos conectados ($count)';
  }

  @override
  String get deviceNameLabel => 'Nome';

  @override
  String get deviceTypeLabel => 'Tipo';

  @override
  String get profileLabel => 'Perfil';

  @override
  String get noBondedDevices => 'Nenhum dispositivo pareado';

  @override
  String get noConnectedDevices => 'Nenhum dispositivo conectado';

  @override
  String get bluetoothDeviceTypeClassic => 'Clássico';

  @override
  String get bluetoothDeviceTypeLowEnergy => 'Bluetooth LE';

  @override
  String get bluetoothDeviceTypeDual => 'Modo duplo';

  @override
  String get bluetoothDeviceTypeUnknown => 'Desconhecido';

  @override
  String get bluetoothProfileHeadset => 'Fone de ouvido';

  @override
  String get bluetoothProfileA2dp => 'A2DP';

  @override
  String get bluetoothProfileHealth => 'Saúde';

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
      'A permissão de dispositivos próximos é necessária para detalhes do Bluetooth.';

  @override
  String get locationServicesLabel => 'Serviços de localização';

  @override
  String get gpsProviderLabel => 'Provedor GPS';

  @override
  String get networkProviderLabel => 'Provedor de rede';

  @override
  String get passiveProviderLabel => 'Provedor passivo';

  @override
  String get fusedProviderLabel => 'Provedor combinado';

  @override
  String get providersLabel => 'Provedores ativados';

  @override
  String get locationFixGroupTitle => 'Últimas localizações conhecidas';

  @override
  String locationFixGroupTitleCount(int count) {
    return 'Últimas localizações conhecidas ($count)';
  }

  @override
  String get providerLabel => 'Provedor';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get accuracyLabel => 'Precisão (m)';

  @override
  String get altitudeLabel => 'Altitude (m)';

  @override
  String get speedLabel => 'Velocidade (m/s)';

  @override
  String get bearingLabel => 'Direção (°)';

  @override
  String get fixTimeLabel => 'Hora da localização';

  @override
  String get mockLocationLabel => 'Localização simulada';

  @override
  String get noLocationFixes => 'Nenhuma localização disponível';

  @override
  String get gnssGroupTitle => 'GNSS / satélites';

  @override
  String get satellitesVisibleLabel => 'Satélites visíveis';

  @override
  String get satellitesUsedLabel => 'Usados na localização';

  @override
  String get constellationsLabel => 'Constelações';

  @override
  String get averageCn0Label => 'Sinal médio (C/N0 dB-Hz)';

  @override
  String get constellationAverageCn0Label =>
      'Sinal por constelação (C/N0 dB-Hz)';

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
  String get constellationUnknown => 'Desconhecida';

  @override
  String get constellationOther => 'Outra';

  @override
  String get locationPermissionRationale =>
      'A permissão de localização é necessária para os detalhes de localização do dispositivo.';

  @override
  String get preciseLocationRationale =>
      'A permissão de localização precisa é necessária para os detalhes dos satélites GNSS.';

  @override
  String get externalIpDescription =>
      'O IP externo não é lido automaticamente. Pressione o botão para consultar o ipify.org sobre os endereços IPv4 e IPv6 públicos. O ipify.org verá seu endereço IP.';

  @override
  String get externalIpProviderNote =>
      'Serviço: ipify.org (HTTPS, somente sob demanda)';

  @override
  String get checkExternalIpButton => 'Verificar IP externo';

  @override
  String get checkingExternalIp => 'Verificando IP externo…';

  @override
  String get ipv4AddressLabel => 'Endereço IPv4';

  @override
  String get ipv6AddressLabel => 'Endereço IPv6';

  @override
  String get externalIpNotChecked => 'Ainda não verificado';

  @override
  String get externalIpLookupFailed => 'A solicitação falhou';

  @override
  String get externalIpNoIpv6 =>
      'Indisponível — sem conexão IPv6 ou a solicitação falhou';

  @override
  String get appearanceTitle => 'Aparência';

  @override
  String get themeSystem => 'Padrão do sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageDirectionNote =>
      'Idiomas da direita para a esquerda invertem a direção do layout.';

  @override
  String versionValue(String version) {
    return 'Versão $version';
  }

  @override
  String get close => 'Fechar';

  @override
  String get glossaryAirplaneMode =>
      'O modo avião desliga os rádios Wi-Fi, celular e Bluetooth, então o telefone não consegue se conectar a redes até ser desativado.';

  @override
  String get glossaryDataSaver =>
      'A Economia de dados do Android limita o uso de dados móveis em segundo plano pelos aplicativos, a menos que tenham acesso irrestrito.';

  @override
  String get glossaryDefaultNetwork =>
      'A rede que o Android prefere atualmente para o tráfego de internet, como Wi-Fi ou dados móveis. O valor mostra os tipos de transporte dela.';

  @override
  String get glossaryDefaultDataSubscription =>
      'O ID da assinatura que o Android usa para dados móveis por padrão, geralmente o SIM ou eSIM selecionado.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifica o SIM ou eSIM que o Android usa para dados móveis por padrão. Na Visão geral mostra o nome desse SIM; aqui indica se esta assinatura é a padrão.';

  @override
  String get glossaryTransports =>
      'Os tipos de enlace de rede usados por esta rede, como Wi-Fi, celular, Ethernet, VPN ou Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Se o Android acredita que esta rede consegue chegar à internet.';

  @override
  String get glossaryValidatedInternet =>
      'Se o Android verificou com sucesso que esta rede tem acesso real à internet.';

  @override
  String get glossaryCaptivePortal =>
      'Se esta rede está atrás de um portal cativo, como uma página de login de hotel ou cafeteria.';

  @override
  String get glossaryMetered =>
      'Se esta rede é tratada como medida, ou seja, o uso de dados pode contar para um limite ou custar mais.';

  @override
  String get glossaryInterfaceName =>
      'A interface de rede do sistema usada nesta conexão, como wlan0 para Wi-Fi ou rmnet0 para celular.';

  @override
  String get glossaryLocalAddresses =>
      'Os endereços IP e comprimentos de prefixo atribuídos a este dispositivo na rede, em notação CIDR como 192.168.1.23/24.';

  @override
  String get glossaryRoutes =>
      'Entradas da tabela de rotas desta rede. Cada linha mostra um destino, o gateway por onde passam os pacotes (indicado por uma seta) e a interface de saída entre colchetes.';

  @override
  String get glossaryDnsServers =>
      'Os servidores do sistema de nomes de domínio (DNS) usados para converter nomes de host em endereços IP.';

  @override
  String get glossarySearchDomains =>
      'Sufixos de domínio que o Android acrescenta quando você usa um nome de host curto nesta rede.';

  @override
  String get glossaryPrivateDnsActive =>
      'Se o DNS privado do Android (DNS sobre TLS) está ativo nesta rede.';

  @override
  String get glossaryPrivateDnsHostname =>
      'O nome do host do servidor DNS privado, se o Android estiver usando um.';

  @override
  String get glossaryHttpProxy =>
      'O proxy HTTP usado pelo Android nesta rede, se houver. Uma conexão direta aparece como Não disponível.';

  @override
  String get glossaryInterfaceUp =>
      'Se a interface de rede está ativa e pode transportar tráfego.';

  @override
  String get glossaryMtu =>
      'Unidade máxima de transmissão (MTU): o maior tamanho de pacote IP que a interface pode enviar sem fragmentação, em bytes.';

  @override
  String get glossaryInterfaceAddresses =>
      'Os endereços IP atribuídos atualmente a esta interface de rede.';

  @override
  String get glossaryWifiEnabled => 'Se o rádio Wi-Fi está ligado.';

  @override
  String get glossarySsid =>
      'SSID é o nome da rede Wi-Fi. O Android pode ocultá-lo sem permissão de localização ou quando os serviços de localização estão desativados.';

  @override
  String get glossaryWifiSignalStrength =>
      'Intensidade do sinal em dBm (decibéis em relação a um miliwatt). Valores mais próximos de 0 são mais fortes; por exemplo, −40 dBm é mais forte que −80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'A velocidade atual do link Wi-Fi entre o telefone e o ponto de acesso, em megabits por segundo.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'A velocidade atual do link de recebimento (download) Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'A velocidade atual do link de envio (upload) Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryFrequency =>
      'A frequência central do canal Wi-Fi, em megahertz (MHz).';

  @override
  String get glossaryChannel =>
      'O número do canal Wi-Fi dentro da sua banda de frequência.';

  @override
  String get glossaryBand =>
      'A banda de frequência Wi-Fi em uso, como 2,4 GHz, 5 GHz, 6 GHz ou 60 GHz.';

  @override
  String get glossaryWifiStandard =>
      'A geração Wi-Fi ou padrão IEEE 802.11 usado pela conexão, como Wi-Fi 5 (802.11ac) ou Wi-Fi 6 (802.11ax).';

  @override
  String get glossaryWifiSecurity =>
      'O protocolo de segurança usado para proteger a conexão Wi-Fi.';

  @override
  String get glossaryCellularDataEnabled =>
      'Se os dados móveis estão ativados para a assinatura de dados padrão.';

  @override
  String get glossaryCarrierName =>
      'O nome da operadora armazenado no perfil SIM ou eSIM. Alguns dispositivos podem ocultá-lo ou deixá-lo vazio.';

  @override
  String get glossaryDisplayName =>
      'O nome visível que o Android atribui a este SIM ou eSIM, muitas vezes o nome da operadora ou um rótulo personalizado.';

  @override
  String get glossarySubscriptionId =>
      'O identificador numérico do Android para esta assinatura SIM ou eSIM. Não é um número de telefone nem um ICCID.';

  @override
  String get glossarySimSlot =>
      'O índice lógico do slot SIM que o Android informa para esta assinatura. Não corresponde necessariamente à bandeja SIM física.';

  @override
  String get glossarySimType =>
      'Se o Android informa esta assinatura como SIM integrado (eSIM) ou SIM físico. Este campo requer Android 9 ou mais recente.';

  @override
  String get glossaryMcc =>
      'Código de país móvel (MCC): um número de três dígitos que identifica o país da rede de origem do SIM.';

  @override
  String get glossaryMnc =>
      'Código de rede móvel (MNC): dígitos que identificam a operadora dentro do país.';

  @override
  String get glossaryCountryIso =>
      'O código de país ISO associado ao SIM ou ao registro atual, como us ou gb.';

  @override
  String get glossaryRoaming =>
      'Se o telefone está registrado atualmente em uma rede fora da rede de origem do SIM.';

  @override
  String get glossarySimState =>
      'O estado atual do cartão SIM, como Pronto, PIN necessário ou Ausente.';

  @override
  String get glossaryDataNetworkType =>
      'A tecnologia de rede móvel usada atualmente para dados, como LTE ou 5G NR.';

  @override
  String get glossaryVoiceNetworkType =>
      'A tecnologia de rede móvel usada atualmente para chamadas de voz, como LTE ou 5G NR.';

  @override
  String get glossaryDataState =>
      'O estado atual da conexão de dados móveis, como Conectado, Conectando ou Desconectado.';

  @override
  String get glossarySignalLevel =>
      'O nível geral de intensidade do sinal informado pelo Android, normalmente de 0 (nenhum) a 4 (forte).';

  @override
  String get glossaryBluetoothSupported =>
      'Se este dispositivo tem hardware e suporte Bluetooth.';

  @override
  String get glossaryBluetoothEnabled => 'Se o rádio Bluetooth está ligado.';

  @override
  String get glossaryDeviceName =>
      'O nome informado pelo dispositivo Bluetooth.';

  @override
  String get glossaryDeviceType =>
      'O tipo de rádio Bluetooth: Clássico (BR/EDR), Low Energy (BLE) ou modo duplo (ambos).';

  @override
  String get glossaryProfile =>
      'O perfil Bluetooth usado por este dispositivo conectado, que descreve o tipo de serviço que ele oferece.';

  @override
  String get glossaryLocationServices =>
      'Se o interruptor de Localização do sistema Android está ligado.';

  @override
  String get glossaryGpsProvider =>
      'O provedor de localização GPS usa sinais de satélite para uma posição precisa.';

  @override
  String get glossaryNetworkProvider =>
      'O provedor de localização de rede está ativado. Ele estima a posição a partir de sinais Wi-Fi e de rede móvel.';

  @override
  String get glossaryPassiveProvider =>
      'O provedor de localização passivo recebe atualizações de localização de outros aplicativos sem solicitar as suas próprias.';

  @override
  String get glossaryEnabledProviders =>
      'Os provedores de localização que o Android permite atualmente fornecer informações de localização.';

  @override
  String get glossaryProvider =>
      'O provedor de localização que produziu esta posição, como GPS, rede, passivo ou combinado.';

  @override
  String get glossaryLatitude =>
      'Latitude em graus decimais. Valores positivos ficam ao norte do equador; negativos, ao sul.';

  @override
  String get glossaryLongitude =>
      'Longitude em graus decimais. Valores positivos ficam a leste do meridiano de Greenwich; negativos, a oeste.';

  @override
  String get glossaryAccuracy =>
      'Raio de precisão horizontal estimado em metros. Valores menores são mais precisos.';

  @override
  String get glossaryAltitude =>
      'Altitude em relação ao elipsoide de referência, em metros.';

  @override
  String get glossarySpeed =>
      'Velocidade em relação ao solo, em metros por segundo.';

  @override
  String get glossaryBearing =>
      'Direção do movimento em graus, no sentido horário a partir do norte, de 0 a 360.';

  @override
  String get glossaryFixTime => 'A hora em que a posição foi registrada.';

  @override
  String get glossarySatellitesVisible =>
      'O número de satélites GNSS visíveis atualmente para o receptor.';

  @override
  String get glossarySatellitesUsed =>
      'O número de satélites visíveis usados para calcular a última posição.';

  @override
  String get glossaryConstellations =>
      'Os sistemas de navegação por satélite que contribuem para o GNSS, como GPS, GLONASS, BeiDou e Galileo, com a contagem de satélites.';

  @override
  String get glossaryIpv4Address =>
      'O endereço IPv4 público retornado pelo ipify.org para a conexão de internet deste dispositivo, se disponível.';

  @override
  String get glossaryIpv6Address =>
      'O endereço IPv6 público retornado pelo ipify.org, se a conexão suportar IPv6.';

  @override
  String get glossaryTransportWifi =>
      'Wi-Fi é uma tecnologia de rede local sem fio usada para internet e conexões locais.';

  @override
  String get glossaryTransportCellular =>
      'O celular usa a rede de rádio de uma operadora móvel para chamadas e dados móveis.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet é uma conexão de rede por cabo, muitas vezes via USB-C ou uma base em telefones.';

  @override
  String get glossaryTransportVpn =>
      'VPN significa rede privada virtual. O Android encaminha o tráfego por um túnel seguro, e os aplicativos veem a VPN como a rede ativa.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth é uma tecnologia sem fio de curto alcance. O Android pode usá-la para acesso à rede via compartilhamento de conexão Bluetooth ou uma rede pessoal.';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite que dispositivos próximos se comuniquem diretamente sem ponto de acesso.';

  @override
  String get glossaryTransportLowPan =>
      'Low-Power WAN (LoWPAN) é um transporte sem fio de baixo consumo usado em pequenas redes IoT.';

  @override
  String get glossaryTransportUsb =>
      'A rede USB transporta tráfego de rede por um cabo ou adaptador USB.';

  @override
  String get glossaryTransportSatellite =>
      'A rede por satélite usa um enlace de satélite para conectividade, muitas vezes em áreas remotas.';

  @override
  String get glossaryTransportThread =>
      'Thread é um protocolo de rede em malha de baixo consumo para dispositivos de casa inteligente. O Android pode usá-lo como transporte IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'A banda de 2,4 GHz alcança mais longe e atravessa melhor paredes, mas é mais lenta e mais congestionada.';

  @override
  String get glossaryBand5Ghz =>
      'A banda de 5 GHz é mais rápida que 2,4 GHz e tem menos interferência, mas alcance menor.';

  @override
  String get glossaryBand6Ghz =>
      'A banda de 6 GHz é usada por Wi-Fi 6E e Wi-Fi 7. Oferece mais espectro e menos congestionamento, com alcance menor.';

  @override
  String get glossaryBand60Ghz =>
      'A banda de 60 GHz (WiGig) oferece velocidades muito altas em distâncias muito curtas.';

  @override
  String get glossaryStandardLegacy =>
      'Padrões 802.11 antigos, anteriores ao Wi-Fi 4. São lentos e agora obsoletos.';

  @override
  String get glossaryStandard11n =>
      '802.11n é Wi-Fi 4. Introduziu MIMO e funciona em 2,4 GHz e 5 GHz.';

  @override
  String get glossaryStandard11ac =>
      '802.11ac é Wi-Fi 5. Trouxe velocidades mais altas, principalmente na banda de 5 GHz.';

  @override
  String get glossaryStandard11ax =>
      '802.11ax é Wi-Fi 6 ou Wi-Fi 6E. Melhora a eficiência em redes congestionadas; o 6E acrescenta a banda de 6 GHz.';

  @override
  String get glossaryStandard11ad =>
      '802.11ad é WiGig em 60 GHz. É muito rápido em distâncias muito curtas.';

  @override
  String get glossaryStandard11be =>
      '802.11be é Wi-Fi 7. Oferece velocidades mais altas e menor latência usando 2,4, 5 e 6 GHz.';

  @override
  String get glossarySecurityOpen =>
      'Uma rede Wi-Fi aberta não tem criptografia nem senha, então dispositivos próximos podem potencialmente observar o tráfego.';

  @override
  String get glossarySecurityWep =>
      'WEP é um padrão de criptografia Wi-Fi obsoleto e inseguro, facilmente quebrado.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK usa uma senha compartilhada. WPA2 é mais forte que o WPA original.';

  @override
  String get glossarySecurityEap =>
      'O Wi-Fi corporativo usa EAP (protocolo de autenticação extensível) com um servidor de login ou certificado em vez de uma única senha compartilhada.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal usa SAE (autenticação simultânea de iguais) para proteger senhas contra adivinhação offline.';

  @override
  String get glossarySecurityOwe =>
      'Enhanced Open (OWE) criptografa o tráfego em uma rede Wi-Fi aberta sem exigir uma senha compartilhada.';

  @override
  String get glossarySecurityOsen =>
      'OSEN é um modo de segurança do Hotspot 2.0 para redes Wi-Fi abertas de operadoras móveis.';

  @override
  String get glossarySecurityWapiPsk =>
      'WAPI-PSK é um padrão chinês de segurança WLAN que usa uma chave pré-compartilhada.';

  @override
  String get glossarySecurityWapiCert =>
      'WAPI-Cert é um padrão chinês de segurança WLAN que usa certificados.';

  @override
  String get glossarySecurityEapWpa3Enterprise =>
      'WPA3-Enterprise usa autenticação EAP com criptografia mais forte para redes corporativas.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise 192 bits é um modo do WPA3-Enterprise com força criptográfica de 192 bits.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'Wi-Fi Passpoint (Hotspot 2.0) versões 1 e 2 permitem roaming automático seguro entre hotspots participantes.';

  @override
  String get glossarySecurityPasspointR3 =>
      'Wi-Fi Passpoint versão 3 acrescenta recursos de segurança e privacidade para roaming automático entre hotspots.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, protocolo de provisionamento de dispositivos) configura dispositivos Wi-Fi com segurança usando um código QR ou NFC.';

  @override
  String get glossarySimTypeEsim =>
      'Um eSIM é um chip SIM integrado e reprogramável dentro do dispositivo. Os perfis da operadora são baixados em vez de trocar um cartão.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Um SIM físico é um cartão removível que armazena a assinatura da operadora.';

  @override
  String get glossarySimStateAbsent =>
      'Nenhum cartão SIM foi detectado nesse slot.';

  @override
  String get glossarySimStatePinRequired =>
      'O SIM está bloqueado e precisa do PIN para desbloquear.';

  @override
  String get glossarySimStatePukRequired =>
      'O SIM foi bloqueado após muitas tentativas de PIN erradas e precisa do código PUK da operadora.';

  @override
  String get glossarySimStateNetworkLocked =>
      'O SIM está bloqueado para uma rede de operadora específica.';

  @override
  String get glossarySimStateReady => 'O SIM está pronto para uso.';

  @override
  String get glossarySimStateNotReady =>
      'O SIM está presente, mas ainda não está pronto, por exemplo enquanto inicializa.';

  @override
  String get glossarySimStatePermDisabled =>
      'O SIM foi desativado permanentemente pela operadora ou pelo sistema.';

  @override
  String get glossarySimStateCardIoError =>
      'O telefone não conseguiu se comunicar com o cartão SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'O SIM está restrito pela política da operadora.';

  @override
  String get glossaryDataStateDisconnected =>
      'Não há conexão de dados móveis ativa.';

  @override
  String get glossaryDataStateConnecting =>
      'O telefone está estabelecendo uma conexão de dados móveis.';

  @override
  String get glossaryDataStateConnected =>
      'A conexão de dados móveis está ativa.';

  @override
  String get glossaryDataStateSuspended =>
      'A conexão de dados móveis está temporariamente suspensa.';

  @override
  String get glossaryDataStateDisconnecting =>
      'O telefone está encerrando a conexão de dados móveis.';

  @override
  String get glossaryDataStateHandover =>
      'A conexão de dados móveis está passando entre tecnologias de rede ou células.';

  @override
  String get glossaryNetworkType5gNr =>
      '5G NR (New Radio) é o padrão móvel de quinta geração, com velocidades maiores e menor latência que 4G.';

  @override
  String get glossaryNetworkTypeLte =>
      'LTE (Long Term Evolution) é o padrão móvel de quarta geração (4G).';

  @override
  String get glossaryNetworkTypeHspap =>
      'HSPA+ é uma tecnologia de dados 3G evoluída, mais rápida que o HSPA básico.';

  @override
  String get glossaryNetworkTypeHspa =>
      'HSPA (High Speed Packet Access) é uma tecnologia de dados móveis 3G.';

  @override
  String get glossaryNetworkTypeHsdpa =>
      'HSDPA (High Speed Downlink Packet Access) acrescenta downloads mais rápidos às redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) acrescenta uploads mais rápidos às redes UMTS 3G.';

  @override
  String get glossaryNetworkTypeUmts =>
      'UMTS (Universal Mobile Telecommunications System) é um padrão móvel 3G.';

  @override
  String get glossaryNetworkTypeTdScdma =>
      'TD-SCDMA é um padrão móvel 3G usado principalmente na China.';

  @override
  String get glossaryNetworkTypeEvdoB =>
      'EVDO B (Evolution-Data Optimized revisão B) é um padrão de dados CDMA 3G mais rápido.';

  @override
  String get glossaryNetworkTypeEvdoA =>
      'EVDO A (Evolution-Data Optimized revisão A) é um padrão de dados CDMA 3G.';

  @override
  String get glossaryNetworkTypeEvdo0 =>
      'EVDO 0 (Evolution-Data Optimized revisão 0) é um padrão de dados CDMA 3G inicial.';

  @override
  String get glossaryNetworkTypeEhrpd =>
      'eHRPD (Evolved High Rate Packet Data) é uma tecnologia CDMA/EVDO que interopera com LTE.';

  @override
  String get glossaryNetworkTypeIwlan =>
      'IWLAN é Interworking WLAN, usado para serviços móveis como chamadas Wi-Fi por uma conexão Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) é um padrão móvel 2G/3G mais antigo.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) é uma tecnologia de dados 2,5G sobre GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) é uma tecnologia de dados 2G inicial.';

  @override
  String get glossaryNetworkTypeGsm =>
      'GSM (Global System for Mobile Communications) é um padrão móvel 2G.';

  @override
  String get glossaryNetworkTypeIden =>
      'iDEN (Integrated Digital Enhanced Network) é uma tecnologia de rádio troncalizado e móvel mais antiga.';

  @override
  String get glossaryNetworkType1xRtt =>
      '1xRTT é CDMA2000 1x, uma tecnologia de dados CDMA 2,5G/3G.';

  @override
  String get glossaryDeviceTypeClassic =>
      'Bluetooth Clássico (BR/EDR) é usado em perfis de áudio e dados mais antigos.';

  @override
  String get glossaryDeviceTypeLowEnergy =>
      'Bluetooth LE (Low Energy) é otimizado para dispositivos de baixo consumo, como sensores e vestíveis.';

  @override
  String get glossaryDeviceTypeDual =>
      'Um dispositivo Bluetooth de modo duplo suporta tanto Bluetooth Clássico quanto Bluetooth Low Energy.';

  @override
  String get glossaryProfileHeadset =>
      'O perfil Fone de ouvido transporta áudio do fone e sinais de microfone.';

  @override
  String get glossaryProfileA2dp =>
      'A2DP (Advanced Audio Distribution Profile) transmite áudio estéreo de alta qualidade para fones de ouvido ou caixas de som.';

  @override
  String get glossaryProfileHealth =>
      'O perfil Saúde é usado por dispositivos médicos Bluetooth.';

  @override
  String get glossaryProfileGatt =>
      'GATT (Generic Attribute Profile) é o protocolo de troca de dados dos dispositivos Bluetooth Low Energy.';

  @override
  String get glossaryProfileGattServer =>
      'O dispositivo atua como servidor GATT, fornecendo dados Bluetooth Low Energy a outro dispositivo.';

  @override
  String get glossaryProfileHidDevice =>
      'HID (Human Interface Device) é usado por teclados, mouses, controles de jogos e dispositivos semelhantes.';

  @override
  String get glossaryProfileSap =>
      'SAP (SIM Access Profile) permite que um carro ou outro dispositivo use o SIM do telefone para chamadas.';

  @override
  String get glossaryConstellationGps =>
      'GPS é o Sistema de Posicionamento Global dos Estados Unidos.';

  @override
  String get glossaryConstellationGlonass =>
      'GLONASS é o sistema russo de navegação por satélite.';

  @override
  String get glossaryConstellationBeidou =>
      'BeiDou é o sistema chinês de navegação por satélite.';

  @override
  String get glossaryConstellationGalileo =>
      'Galileo é o sistema de navegação por satélite da União Europeia.';

  @override
  String get glossaryConstellationQzss =>
      'QZSS é o sistema japonês Quasi-Zenith, que melhora a cobertura GPS no Japão e na Ásia-Pacífico.';

  @override
  String get glossaryConstellationSbas =>
      'SBAS (Satellite Based Augmentation System) melhora a precisão do posicionamento usando satélites geoestacionários.';

  @override
  String get glossaryConstellationNavic =>
      'NavIC é o sistema regional de navegação por satélite da Índia (Navigation with Indian Constellation).';

  @override
  String get glossaryConstellationOther =>
      'Outra constelação de navegação por satélite que não está listada separadamente.';

  @override
  String get glossaryUnknown =>
      'O Android não conseguiu determinar este valor ou não reconhece o valor informado.';

  @override
  String get glossaryFusedProvider =>
      'O provedor de localização combinado junta sinais de GPS, Wi-Fi, rede móvel e sensores para estimar a posição de forma eficiente.';

  @override
  String get glossaryAndroidVersion =>
      'A versão do Android informada por este dispositivo. Versões mais novas expõem mais dados, mas as regras de permissões e dos fabricantes continuam variando.';

  @override
  String get glossaryApiLevel =>
      'O nível numérico de API do Android; por exemplo, 24 significa Android 7.0 e 35 significa Android 15.';

  @override
  String get glossarySecurityPatch =>
      'A data da atualização de segurança do Android. Uma atualização antiga pode explicar um comportamento restrito ou diferente.';

  @override
  String get glossaryWifiHardware =>
      'Se este dispositivo tem hardware Wi-Fi. Quando é Não, as linhas de Wi-Fi permanecem Não disponível.';

  @override
  String get glossaryTelephonyHardware =>
      'Se este dispositivo tem hardware de telefonia celular. Quando é Não, as linhas de SIM e dados móveis permanecem Não disponível.';

  @override
  String get glossaryBluetoothHardware =>
      'Se este dispositivo tem hardware Bluetooth.';

  @override
  String get glossaryGpsHardware =>
      'Se este dispositivo tem hardware GPS (posicionamento por satélite).';

  @override
  String get glossaryEsimCapable =>
      'Se este dispositivo tem um chip eSIM ativado. Esta verificação requer Android 9 ou mais recente e nunca lê o EID nem um identificador de perfil.';

  @override
  String get glossaryDownstreamBandwidth =>
      'A largura de banda de download estimada pelo Android para esta rede, em kilobits por segundo. É uma estimativa, não um teste de velocidade.';

  @override
  String get glossaryUpstreamBandwidth =>
      'A largura de banda de upload estimada pelo Android para esta rede, em kilobits por segundo. É uma estimativa, não um teste de velocidade.';

  @override
  String get glossaryAverageCn0 =>
      'Densidade média portadora-ruído (C/N0) dos satélites visíveis, em dB-Hz. Valores mais altos indicam um sinal mais limpo.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'C/N0 médio de cada constelação de satélites. Valores mais altos indicam um sinal mais limpo para esse sistema.';

  @override
  String get glossaryMockLocation =>
      'Se esta localização veio de um aplicativo de localização simulada em vez de hardware real. Localizações simuladas são úteis para testes, mas não são uma posição real.';
}
