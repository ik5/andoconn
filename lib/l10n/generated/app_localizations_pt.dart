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
  String get defaultDataSubscriptionLabel =>
      'Subscrição predefinida para dados móveis';

  @override
  String get defaultDataSimLabel => 'SIM predefinido para dados móveis';

  @override
  String get androidVersionLabel => 'Versão do Android';

  @override
  String get apiLevelLabel => 'Nível de API';

  @override
  String get securityPatchLabel => 'Atualização de segurança';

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
    return 'Ranhura do cartão SIM $number';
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
  String get transportsLabel => 'Tipos de transporte';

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
  String get transportLowPan =>
      'Rede de área pessoal de baixo consumo (LoWPAN)';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satélite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacidade de acesso à internet';

  @override
  String get validatedCapabilityLabel => 'Acesso à internet verificado';

  @override
  String get captivePortalLabel => 'Portal cativo';

  @override
  String get meteredLabel => 'Rede com consumo de dados contabilizado';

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
  String get privateDnsHostnameLabel =>
      'Nome de anfitrião do servidor DNS privado';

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
      'É necessária a permissão de acesso à localização para consultar os detalhes da ligação Wi-Fi.';

  @override
  String get wifiLocationServicesMessage =>
      'Os serviços de localização estão desativados; o Android pode ocultar o nome da rede.';

  @override
  String get wifiPreciseLocationMessage =>
      'É necessária a permissão de acesso à localização precisa para consultar o nome da rede Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Dados móveis ativados';

  @override
  String get carrierNameLabel => 'Operador';

  @override
  String get displayNameLabel => 'Nome apresentado';

  @override
  String get subscriptionIdLabel => 'ID da subscrição';

  @override
  String get simSlotLabel => 'Ranhura do cartão SIM';

  @override
  String get simTypeLabel => 'Tipo de SIM';

  @override
  String get mobileCountryCodeLabel => 'Código do país da rede móvel (MCC)';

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
  String get dataStateLabel => 'Estado da ligação de dados';

  @override
  String get signalLevelLabel => 'Nível do sinal';

  @override
  String get signalDbmLabel => 'Intensidade do sinal (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensidades do sinal';

  @override
  String get noSims => 'Não há informações disponíveis sobre o SIM';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM físico';

  @override
  String get simStateAbsent => 'Ausente';

  @override
  String get simStatePinRequired => 'PIN necessário';

  @override
  String get simStatePukRequired => 'PUK necessário';

  @override
  String get simStateNetworkLocked => 'Bloqueio de operador';

  @override
  String get simStateReady => 'Pronto';

  @override
  String get simStateNotReady => 'Não está pronto';

  @override
  String get simStatePermDisabled => 'Desativado permanentemente';

  @override
  String get simStateCardIoError => 'Erro de E/S do cartão';

  @override
  String get simStateCardRestricted => 'Cartão com restrições';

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
  String get dataStateHandoverInProgress =>
      'Transferência de ligação em curso (handover)';

  @override
  String get dataStateUnknown => 'Desconhecido';

  @override
  String get phonePermissionRationale =>
      'É necessária a permissão de acesso ao estado do telemóvel para consultar as informações do SIM e da rede móvel.';

  @override
  String get bluetoothSupportedLabel => 'Compatível com Bluetooth';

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
  String get bluetoothProfileHeadset => 'Auscultadores com microfone';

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
      'É necessária a permissão de acesso a dispositivos próximos para consultar as informações de Bluetooth.';

  @override
  String get locationServicesLabel => 'Serviços de localização';

  @override
  String get gpsProviderLabel => 'Fornecedor de localização GPS';

  @override
  String get networkProviderLabel => 'Fornecedor de localização por rede';

  @override
  String get passiveProviderLabel => 'Fornecedor passivo';

  @override
  String get fusedProviderLabel => 'Fornecedor de localização combinada';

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
  String get bearingLabel => 'Rumo (°)';

  @override
  String get fixTimeLabel => 'Hora do registo da posição';

  @override
  String get mockLocationLabel => 'Localização simulada';

  @override
  String get noLocationFixes => 'Nenhuma localização disponível';

  @override
  String get gnssGroupTitle => 'GNSS / satélites';

  @override
  String get satellitesVisibleLabel => 'Satélites visíveis';

  @override
  String get satellitesUsedLabel => 'Utilizados no cálculo da posição';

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
      'É necessária a permissão de acesso à localização para consultar a posição do dispositivo.';

  @override
  String get preciseLocationRationale =>
      'É necessária a permissão de acesso à localização precisa para consultar os dados dos satélites GNSS.';

  @override
  String get externalIpDescription =>
      'O IP externo não é consultado automaticamente. Prima o botão para consultar os endereços públicos IPv4 e IPv6 através do serviço ipify.org. Este serviço receberá o seu endereço IP.';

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
      'Indisponível — não existe ligação IPv6 ou ocorreu um erro no pedido.';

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
      'Os idiomas que se escrevem da direita para a esquerda invertem a direção da interface.';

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
      'Identifica o SIM ou eSIM que o Android utiliza por predefinição para os dados móveis. Na secção «Visão geral», é apresentado o nome desse SIM; aqui indica-se se esta subscrição é a predefinida.';

  @override
  String get glossaryTransports =>
      'Os tipos de ligação de rede utilizados, como Wi-Fi, rede móvel, Ethernet, VPN ou Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Indica se o Android considera que esta rede pode aceder à internet.';

  @override
  String get glossaryValidatedInternet =>
      'Indica se o Android confirmou que esta rede dispõe de acesso efetivo à internet.';

  @override
  String get glossaryCaptivePortal =>
      'Se esta rede está atrás de um portal cativo, como uma página de início de sessão de hotel ou café.';

  @override
  String get glossaryMetered =>
      'Indica se o consumo de dados nesta rede é contabilizado e pode ser descontado do plafond contratado ou implicar custos adicionais.';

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
      'O nome de anfitrião do servidor DNS privado, caso o Android esteja a utilizá-lo.';

  @override
  String get glossaryHttpProxy =>
      'O proxy HTTP utilizado pelo Android nesta rede, se existir. No caso de uma ligação direta, é apresentado «Não disponível».';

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
      'Intensidade do sinal em dBm (decibéis em relação a um miliwatt). Os valores mais próximos de 0 indicam um sinal mais forte; por exemplo, −40 dBm indica um sinal mais forte do que −80 dBm.';

  @override
  String get glossaryLinkSpeed =>
      'A velocidade atual da ligação Wi-Fi entre o telemóvel e o ponto de acesso, em megabits por segundo.';

  @override
  String get glossaryReceiveLinkSpeed =>
      'A velocidade atual de receção (descarregamento) da ligação Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'A velocidade atual de transmissão (carregamento) da ligação Wi-Fi, em megabits por segundo.';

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
      'Indica se os dados móveis estão ativados para a subscrição predefinida de dados móveis.';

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
      'O índice lógico da ranhura do cartão SIM indicado pelo Android para esta subscrição. Não corresponde necessariamente ao suporte físico do cartão SIM.';

  @override
  String get glossarySimType =>
      'Se o Android indica esta subscrição como SIM integrado (eSIM) ou SIM físico. Este campo requer Android 9 ou mais recente.';

  @override
  String get glossaryMcc =>
      'Código do país da rede móvel (MCC): número de três algarismos que identifica o país da rede de origem do SIM.';

  @override
  String get glossaryMnc =>
      'Código de rede móvel (MNC): dígitos que identificam o operador dentro do país.';

  @override
  String get glossaryCountryIso =>
      'O código de país ISO associado ao SIM ou ao registo atual, como us ou gb.';

  @override
  String get glossaryRoaming =>
      'Indica se o telemóvel está atualmente registado numa rede diferente da rede de origem do SIM.';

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
      'O nível geral de intensidade do sinal indicado pelo Android, normalmente entre 0 (sem sinal) e 4 (sinal forte).';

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
      'Indica se os serviços de localização estão ativados nas definições do Android.';

  @override
  String get glossaryGpsProvider =>
      'O fornecedor de localização GPS utiliza sinais de satélite para determinar a posição com precisão.';

  @override
  String get glossaryNetworkProvider =>
      'O fornecedor de localização por rede está ativo. Estima a posição a partir de sinais Wi-Fi e de rede móvel.';

  @override
  String get glossaryPassiveProvider =>
      'O fornecedor passivo de localização recebe atualizações de localização de outras aplicações sem as solicitar diretamente.';

  @override
  String get glossaryEnabledProviders =>
      'Os fornecedores de localização atualmente autorizados pelo Android a fornecer informações de localização.';

  @override
  String get glossaryProvider =>
      'O fornecedor de localização que determinou esta posição, como GPS, por rede, passivo ou combinado.';

  @override
  String get glossaryLatitude =>
      'Latitude em graus decimais. Valores positivos são a norte do equador; negativos, a sul.';

  @override
  String get glossaryLongitude =>
      'Longitude em graus decimais. Valores positivos são a leste do meridiano de Greenwich; negativos, a oeste.';

  @override
  String get glossaryAccuracy =>
      'Raio estimado de incerteza horizontal, em metros. Quanto menor for o valor, maior é a precisão.';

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
      'O número de satélites GNSS visíveis utilizados para calcular a última posição.';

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
      'A rede móvel utiliza a infraestrutura de rádio de um operador para chamadas e dados móveis.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet é uma ligação de rede por cabo. Nos telemóveis, é muitas vezes efetuada através de USB-C ou de uma base de ligação.';

  @override
  String get glossaryTransportVpn =>
      'VPN significa rede privada virtual. O Android encaminha o tráfego por um túnel seguro e as aplicações veem a VPN como a rede ativa.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth é uma tecnologia sem fios de curto alcance. O Android pode utilizá-la para aceder à rede através da partilha de ligação por Bluetooth ou de uma rede de área pessoal (PAN).';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite que dispositivos próximos comuniquem diretamente sem ponto de acesso.';

  @override
  String get glossaryTransportLowPan =>
      'LoWPAN é uma rede sem fios de área pessoal de baixo consumo de energia, utilizada em pequenas redes IoT.';

  @override
  String get glossaryTransportUsb =>
      'A rede USB transporta tráfego de rede através de um cabo ou adaptador USB.';

  @override
  String get glossaryTransportSatellite =>
      'As redes por satélite utilizam ligações via satélite para assegurar a conectividade, frequentemente em zonas remotas.';

  @override
  String get glossaryTransportThread =>
      'Thread é um protocolo de rede em malha de baixo consumo de energia para dispositivos de domótica. O Android pode utilizá-lo como transporte IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'A banda de 2,4 GHz chega mais longe e atravessa melhor as paredes, mas é mais lenta e mais congestionada.';

  @override
  String get glossaryBand5Ghz =>
      'A banda de 5 GHz é mais rápida do que a de 2,4 GHz e tem menos interferências, mas o seu alcance é menor.';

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
      'Uma rede Wi-Fi aberta não utiliza cifragem nem exige uma palavra-passe, pelo que dispositivos próximos poderão observar o tráfego.';

  @override
  String get glossarySecurityWep =>
      'WEP é uma norma de cifragem Wi-Fi obsoleta e insegura, que pode ser facilmente comprometida.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK utiliza uma palavra-passe partilhada. O WPA2 oferece maior segurança do que o WPA original.';

  @override
  String get glossarySecurityEap =>
      'O Wi-Fi empresarial usa EAP (protocolo de autenticação extensível) com um servidor de início de sessão ou certificado em vez de uma única palavra-passe partilhada.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger as palavras-passe contra tentativas offline de as descobrir.';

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
      'WPA3-Enterprise utiliza autenticação EAP com criptografia mais robusta para redes empresariais.';

  @override
  String get glossarySecurityEapWpa3Enterprise192Bit =>
      'WPA3-Enterprise de 192 bits é um modo WPA3-Enterprise que oferece um nível de segurança criptográfica de 192 bits.';

  @override
  String get glossarySecurityPasspointR1R2 =>
      'As versões 1 e 2 do Wi-Fi Passpoint (Hotspot 2.0) permitem roaming automático e seguro entre os pontos de acesso participantes.';

  @override
  String get glossarySecurityPasspointR3 =>
      'A versão 3 do Wi-Fi Passpoint acrescenta funcionalidades de segurança e privacidade para o roaming automático entre pontos de acesso.';

  @override
  String get glossarySecurityDpp =>
      'Wi-Fi Easy Connect (DPP, protocolo de aprovisionamento de dispositivos) configura dispositivos Wi-Fi com segurança através de um código QR ou NFC.';

  @override
  String get glossarySimTypeEsim =>
      'Um eSIM é um chip SIM integrado e reprogramável. Os perfis do operador são descarregados em vez de ser necessário substituir um cartão.';

  @override
  String get glossarySimTypePhysicalSim =>
      'Um SIM físico é um cartão removível que guarda a subscrição do operador.';

  @override
  String get glossarySimStateAbsent =>
      'Não foi detetado nenhum cartão SIM nessa ranhura.';

  @override
  String get glossarySimStatePinRequired =>
      'O SIM está bloqueado e é necessário introduzir o PIN para o desbloquear.';

  @override
  String get glossarySimStatePukRequired =>
      'O SIM foi bloqueado após demasiadas tentativas com um PIN incorreto e necessita do código PUK do operador.';

  @override
  String get glossarySimStateNetworkLocked =>
      'O SIM está bloqueado de modo a só poder ser utilizado na rede de um operador específico.';

  @override
  String get glossarySimStateReady => 'O SIM está pronto a ser utilizado.';

  @override
  String get glossarySimStateNotReady =>
      'O SIM está presente, mas ainda não está pronto, por exemplo, durante a inicialização.';

  @override
  String get glossarySimStatePermDisabled =>
      'O SIM foi desativado permanentemente pelo operador ou pelo sistema.';

  @override
  String get glossarySimStateCardIoError =>
      'O telemóvel não conseguiu comunicar com o cartão SIM.';

  @override
  String get glossarySimStateCardRestricted =>
      'O SIM está sujeito a restrições impostas pelo operador.';

  @override
  String get glossaryDataStateDisconnected =>
      'Não existe uma ligação de dados móveis ativa.';

  @override
  String get glossaryDataStateConnecting =>
      'O telemóvel está a estabelecer uma ligação de dados móveis.';

  @override
  String get glossaryDataStateConnected =>
      'A ligação de dados móveis está ativa.';

  @override
  String get glossaryDataStateSuspended =>
      'A ligação de dados móveis está temporariamente suspensa.';

  @override
  String get glossaryDataStateDisconnecting =>
      'O telemóvel está a terminar a ligação de dados móveis.';

  @override
  String get glossaryDataStateHandover =>
      'A ligação de dados móveis está a ser transferida entre diferentes tecnologias de rede ou células.';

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
      'HSDPA (High Speed Downlink Packet Access) permite descarregamentos mais rápidos nas redes 3G UMTS.';

  @override
  String get glossaryNetworkTypeHsupa =>
      'HSUPA (High Speed Uplink Packet Access) permite carregamentos mais rápidos nas redes 3G UMTS.';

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
      'IWLAN (Interworking WLAN) é utilizado para disponibilizar serviços móveis, como chamadas através de Wi-Fi.';

  @override
  String get glossaryNetworkTypeCdma =>
      'CDMA (Code Division Multiple Access) é uma norma móvel 2G/3G mais antiga.';

  @override
  String get glossaryNetworkTypeEdge =>
      'EDGE (Enhanced Data rates for GSM Evolution) é uma tecnologia de dados 2,5G sobre GSM.';

  @override
  String get glossaryNetworkTypeGprs =>
      'GPRS (General Packet Radio Service) é uma das primeiras tecnologias de dados móveis 2G.';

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
      'O perfil de auscultadores com microfone transmite o áudio e os sinais do microfone.';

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
      'SAP (SIM Access Profile) permite que um automóvel ou outro dispositivo utilize o SIM do telemóvel para efetuar chamadas.';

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
      'QZSS (Quasi-Zenith Satellite System) é o sistema japonês de navegação por satélite que melhora a cobertura do GPS no Japão e na região Ásia-Pacífico.';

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
      'O fornecedor de localização combinada integra sinais de GPS, Wi-Fi, rede móvel e sensores para estimar a posição de forma eficiente.';

  @override
  String get glossaryAndroidVersion =>
      'A versão do Android indicada por este dispositivo. As versões mais recentes disponibilizam mais dados, mas as regras de permissões e as restrições dos fabricantes continuam a variar.';

  @override
  String get glossaryApiLevel =>
      'O nível numérico de API do Android; por exemplo, 24 significa Android 7.0 e 35 significa Android 15.';

  @override
  String get glossarySecurityPatch =>
      'A data da atualização de segurança do Android. Uma atualização antiga pode explicar limitações ou alterações no comportamento do dispositivo.';

  @override
  String get glossaryWifiHardware =>
      'Indica se este dispositivo dispõe de hardware Wi-Fi. Se a resposta for «Não», os campos de Wi-Fi continuam a apresentar «Não disponível».';

  @override
  String get glossaryTelephonyHardware =>
      'Indica se este dispositivo dispõe de hardware de rede móvel. Se a resposta for «Não», os campos do SIM e dos dados móveis continuam a apresentar «Não disponível».';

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
      'Relação média entre a potência da portadora e a densidade espectral de potência do ruído (C/N0) dos satélites visíveis, em dB-Hz. Os valores mais elevados indicam um sinal de melhor qualidade.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'Relação C/N0 média de cada constelação de satélites. Os valores mais elevados indicam um sinal de melhor qualidade para esse sistema.';

  @override
  String get glossaryMockLocation =>
      'Indica se a localização foi fornecida por uma aplicação de localização simulada, em vez de hardware real. As localizações simuladas são úteis para testes, mas não representam necessariamente a posição real do dispositivo.';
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
  String get cellularTitle => 'Rede móvel e SIM';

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
  String get defaultDataSubscriptionLabel =>
      'Assinatura padrão para dados móveis';

  @override
  String get defaultDataSimLabel => 'SIM padrão para dados móveis';

  @override
  String get androidVersionLabel => 'Versão do Android';

  @override
  String get apiLevelLabel => 'Nível de API';

  @override
  String get securityPatchLabel => 'Atualização de segurança';

  @override
  String get deviceFeaturesGroupTitle => 'Recursos do dispositivo';

  @override
  String get wifiHardwareLabel => 'Hardware de Wi-Fi';

  @override
  String get telephonyHardwareLabel => 'Hardware de telefonia celular';

  @override
  String get bluetoothHardwareLabel => 'Hardware Bluetooth';

  @override
  String get gpsHardwareLabel => 'Hardware de GPS';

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
    return 'Slot do SIM $number';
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
  String get transportsLabel => 'Tipos de transporte';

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
  String get transportLowPan => 'Rede pessoal de baixo consumo (LoWPAN)';

  @override
  String get transportUsb => 'USB';

  @override
  String get transportSatellite => 'Satélite';

  @override
  String get transportThread => 'Thread';

  @override
  String get internetCapabilityLabel => 'Capacidade de acesso à internet';

  @override
  String get validatedCapabilityLabel => 'Internet validada';

  @override
  String get captivePortalLabel => 'Portal cativo';

  @override
  String get meteredLabel => 'Rede com uso de dados contabilizado';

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
  String get receiveLinkSpeedLabel => 'Velocidade de recepção (Mbps)';

  @override
  String get transmitLinkSpeedLabel => 'Velocidade de transmissão (Mbps)';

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
      'É necessário permitir o acesso à localização precisa para identificar o nome da rede Wi-Fi.';

  @override
  String get cellularDataEnabledLabel => 'Dados móveis ativados';

  @override
  String get carrierNameLabel => 'Operadora';

  @override
  String get displayNameLabel => 'Nome de exibição';

  @override
  String get subscriptionIdLabel => 'ID da assinatura';

  @override
  String get simSlotLabel => 'Slot do SIM';

  @override
  String get simTypeLabel => 'Tipo de SIM';

  @override
  String get mobileCountryCodeLabel => 'Código do país da rede móvel (MCC)';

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
  String get dataStateLabel => 'Status da conexão de dados';

  @override
  String get signalLevelLabel => 'Nível do sinal';

  @override
  String get signalDbmLabel => 'Intensidade do sinal (dBm)';

  @override
  String get signalStrengthsGroupTitle => 'Intensidades do sinal';

  @override
  String get noSims => 'Nenhuma informação sobre o SIM disponível';

  @override
  String get simTypeEsim => 'eSIM';

  @override
  String get simTypePhysicalSim => 'SIM físico';

  @override
  String get simStateAbsent => 'Ausente';

  @override
  String get simStatePinRequired => 'PIN necessário';

  @override
  String get simStatePukRequired => 'PUK necessário';

  @override
  String get simStateNetworkLocked => 'Bloqueado para uma operadora específica';

  @override
  String get simStateReady => 'Pronto';

  @override
  String get simStateNotReady => 'Ainda não está pronto';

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
  String get dataStateHandoverInProgress => 'Handover em andamento';

  @override
  String get dataStateUnknown => 'Desconhecido';

  @override
  String get phonePermissionRationale =>
      'É necessário conceder a permissão de acesso ao estado do telefone para consultar informações do SIM e da rede móvel.';

  @override
  String get bluetoothSupportedLabel => 'Compatível com Bluetooth';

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
  String get bluetoothDeviceTypeDual => 'Modo dual';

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
      'A permissão de acesso a dispositivos próximos é necessária para consultar informações do Bluetooth.';

  @override
  String get locationServicesLabel => 'Serviços de localização';

  @override
  String get gpsProviderLabel => 'Provedor GPS';

  @override
  String get networkProviderLabel => 'Provedor de rede';

  @override
  String get passiveProviderLabel => 'Provedor passivo';

  @override
  String get fusedProviderLabel => 'Provedor de localização integrada';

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
  String get bearingLabel => 'Rumo (°)';

  @override
  String get fixTimeLabel => 'Horário do posicionamento';

  @override
  String get mockLocationLabel => 'Localização simulada';

  @override
  String get noLocationFixes => 'Nenhuma localização disponível';

  @override
  String get gnssGroupTitle => 'GNSS / satélites';

  @override
  String get satellitesVisibleLabel => 'Satélites visíveis';

  @override
  String get satellitesUsedLabel => 'Usados no cálculo da posição';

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
      'É necessário permitir o acesso à localização precisa para consultar informações dos satélites GNSS.';

  @override
  String get externalIpDescription =>
      'O IP externo não é lido automaticamente. Pressione o botão para consultar o ipify.org sobre os endereços IPv4 e IPv6 públicos. O ipify.org verá seu endereço IP.';

  @override
  String get externalIpProviderNote =>
      'Serviço: ipify.org (HTTPS, somente por solicitação do usuário)';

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
      'Indisponível — conexão IPv6 inexistente ou falha na solicitação.';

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
      'A rede que o Android prefere atualmente para o tráfego de internet, como Wi-Fi ou dados móveis. O valor indica os tipos de transporte utilizados.';

  @override
  String get glossaryDefaultDataSubscription =>
      'O ID da assinatura que o Android usa para dados móveis por padrão, geralmente o SIM ou eSIM selecionado.';

  @override
  String get glossaryDefaultDataSim =>
      'Identifica o SIM ou eSIM que o Android usa para dados móveis por padrão. Na Visão geral mostra o nome desse SIM; aqui indica se esta assinatura é a padrão.';

  @override
  String get glossaryTransports =>
      'Os tipos de enlace de rede utilizados, como Wi-Fi, rede móvel, Ethernet, VPN ou Bluetooth.';

  @override
  String get glossaryInternetCapability =>
      'Indica se o Android considera que esta rede é capaz de acessar a internet.';

  @override
  String get glossaryValidatedInternet =>
      'Se o Android verificou com sucesso que esta rede tem acesso real à internet.';

  @override
  String get glossaryCaptivePortal =>
      'Se esta rede está atrás de um portal cativo, como uma página de login de hotel ou cafeteria.';

  @override
  String get glossaryMetered =>
      'Indica se a rede contabiliza o consumo de dados, que pode estar sujeito a uma franquia ou gerar custos adicionais.';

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
      'Velocidade atual de recepção (download) da conexão Wi-Fi, em megabits por segundo.';

  @override
  String get glossaryTransmitLinkSpeed =>
      'Velocidade atual de transmissão (upload) da conexão Wi-Fi, em megabits por segundo.';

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
      'Indica se os dados móveis estão ativados para a assinatura padrão de dados móveis.';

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
      'Índice lógico do slot do SIM informado pelo Android para esta assinatura. Ele não corresponde necessariamente à bandeja física do cartão SIM.';

  @override
  String get glossarySimType =>
      'Se o Android informa esta assinatura como SIM integrado (eSIM) ou SIM físico. Este campo requer Android 9 ou mais recente.';

  @override
  String get glossaryMcc =>
      'Código do país da rede móvel (MCC): número de três dígitos que identifica o país da rede de origem do SIM.';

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
      'Indica se os serviços de localização estão ativados nas configurações do Android.';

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
      'Provedores atualmente autorizados pelo Android a fornecer informações de localização.';

  @override
  String get glossaryProvider =>
      'O provedor de localização que determinou esta posição, como GPS, rede, passivo ou integrado.';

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
      'A rede móvel utiliza os sinais de rádio de uma operadora para realizar chamadas e transmitir dados móveis.';

  @override
  String get glossaryTransportEthernet =>
      'Ethernet é uma conexão de rede por cabo, muitas vezes via USB-C ou uma base em telefones.';

  @override
  String get glossaryTransportVpn =>
      'VPN significa rede privada virtual. O Android encaminha o tráfego por um túnel seguro, e os aplicativos veem a VPN como a rede ativa.';

  @override
  String get glossaryTransportBluetooth =>
      'Bluetooth é uma tecnologia de comunicação sem fio de curto alcance. O Android pode utilizá-la para acessar a rede por meio do compartilhamento de conexão ou de uma rede de área pessoal (PAN).';

  @override
  String get glossaryTransportWifiAware =>
      'Wi-Fi Aware permite que dispositivos próximos se comuniquem diretamente sem ponto de acesso.';

  @override
  String get glossaryTransportLowPan =>
      'LoWPAN é uma rede pessoal sem fio de baixo consumo de energia, utilizada principalmente por dispositivos IoT.';

  @override
  String get glossaryTransportUsb =>
      'A rede USB transporta tráfego de rede por um cabo ou adaptador USB.';

  @override
  String get glossaryTransportSatellite =>
      'A rede por satélite usa um enlace de satélite para conectividade, muitas vezes em áreas remotas.';

  @override
  String get glossaryTransportThread =>
      'Thread é um protocolo de rede mesh de baixo consumo de energia destinado a dispositivos de automação residencial. O Android pode utilizá-lo como transporte IPv6.';

  @override
  String get glossaryBand24Ghz =>
      'A banda de 2,4 GHz alcança mais longe e atravessa melhor paredes, mas é mais lenta e mais congestionada.';

  @override
  String get glossaryBand5Ghz =>
      'A banda de 5 GHz oferece maior velocidade e menos interferência que a de 2,4 GHz, mas possui menor alcance.';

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
      'WEP é um padrão obsoleto e inseguro de criptografia Wi-Fi, que pode ser facilmente comprometido.';

  @override
  String get glossarySecurityPsk =>
      'WPA/WPA2-PSK usa uma senha compartilhada. WPA2 é mais forte que o WPA original.';

  @override
  String get glossarySecurityEap =>
      'O Wi-Fi corporativo usa EAP (protocolo de autenticação extensível) com um servidor de login ou certificado em vez de uma única senha compartilhada.';

  @override
  String get glossarySecuritySae =>
      'WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger senhas contra tentativas de descoberta offline.';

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
      'WPA3-Enterprise de 192 bits é um modo que oferece um nível de segurança criptográfica de 192 bits.';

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
      'O SIM está bloqueado para uso em uma rede de uma operadora específica.';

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
      'A conexão de dados móveis está sendo transferida entre diferentes tecnologias de rede ou células.';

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
      'Bluetooth LE (Low Energy) é otimizado para dispositivos de baixo consumo de energia, como sensores e dispositivos vestíveis.';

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
      'QZSS (Quasi-Zenith Satellite System) é o sistema japonês de navegação por satélite que melhora a cobertura do GPS no Japão e na região Ásia-Pacífico.';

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
      'O provedor de localização integrada combina sinais de GPS, Wi-Fi, rede móvel e sensores para estimar a posição de forma eficiente.';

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
      'Relação média entre a potência da portadora e a densidade espectral de potência do ruído (C/N0) dos satélites visíveis, em dB-Hz. Valores maiores indicam melhor qualidade do sinal.';

  @override
  String get glossaryConstellationAverageCn0 =>
      'C/N0 médio de cada constelação de satélites. Valores mais altos indicam um sinal mais limpo para esse sistema.';

  @override
  String get glossaryMockLocation =>
      'Indica se a posição foi fornecida por um aplicativo de localização simulada, em vez de hardware real. Posições simuladas são úteis para testes, mas não representam necessariamente a localização real do dispositivo.';
}
