# AndoConn — Improve European Portuguese localization (pt)

## Summary

This pull request improves the European Portuguese (Portugal) localization in `lib/l10n/app_pt.arb`. It addresses inaccurate or overly literal translations, inconsistent network and telecommunications terminology, grammatical agreement, and UI readability while preserving all message identifiers and placeholders. Existing valid Portuguese translations and the project's European Portuguese register are retained.

- Corrected or refined 103 existing message values. No messages were added or deleted.
- Preserved the original key order, locale identifier (`pt`), and file formatting.
- Checked all 392 localized messages against the English template.
- Preserved all 11 messages with placeholders.
- No changes were made to English, Brazilian Portuguese, or other translations, generated Dart files, or application logic.

Source: [European Portuguese ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_pt.arb), compared against [English ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_en.arb).

Reviewed original Portuguese blob SHA: `f640dcd491f979cb2ce395a9f400b14406b16206`.
Reviewed English blob SHA: `3c3e12c2337391b6475707b9ebf857b0e0f7c422`.

## Changes

The tables below list the exact proposed values in European Portuguese. Line numbers refer to the reviewed original file. Technical corrections and readability improvements are both included; not every change represents a mistranslation.

### Technical terminology and translation corrections

| Line | ARB key | Recommended European Portuguese translation | Reason |
|---:|---|---|---|
| 22 | `defaultDataSubscriptionLabel` | Subscrição predefinida para dados móveis | Clarifies the role of the default mobile-data subscription. |
| 23 | `defaultDataSimLabel` | SIM predefinido para dados móveis | Explicitly identifies the SIM selected for mobile data. |
| 26 | `securityPatchLabel` | Atualização de segurança | Uses natural Android security-update terminology. |
| 35 | `simSlotTitle` | Ranhura do cartão SIM {number} | Corrects ranura to the European Portuguese ranhura and preserves the placeholder. |
| 42 | `transportsLabel` | Tipos de transporte | Clarifies that the field lists network transport types. |
| 49 | `transportLowPan` | Rede de área pessoal de baixo consumo (LoWPAN) | Corrects the confusion between LoWPAN and LPWAN inherited from the source. |
| 53 | `internetCapabilityLabel` | Capacidade de acesso à internet | Makes the Android network capability unambiguous. |
| 54 | `validatedCapabilityLabel` | Acesso à internet verificado | Clarifies that connectivity has been verified, rather than the internet itself. |
| 56 | `meteredLabel` | Rede com consumo de dados contabilizado | Metered refers to accounting for data usage, not necessarily restricting network access. |
| 63 | `privateDnsHostnameLabel` | Nome de anfitrião do servidor DNS privado | Preserves the distinction between a hostname and a generic server name. |
| 102 | `wifiSecurityEapWpa3Enterprise192Bit` | WPA3-Enterprise de 192 bits | Corrects Portuguese word order while retaining the protocol name. |
| 113 | `simSlotLabel` | Ranhura do cartão SIM | Corrects ranura and matches the slot title. |
| 115 | `mobileCountryCodeLabel` | Código do país da rede móvel (MCC) | Clarifies that the code identifies the mobile network's country. |
| 122 | `dataStateLabel` | Estado da ligação de dados | Indicates the state of the mobile-data connection, rather than the data. |
| 126 | `noSims` | Não há informações disponíveis sobre o SIM | Restores the meaning of availability and improves clarity. |
| 128 | `simTypePhysicalSim` | SIM físico | Corrects grammatical gender, consistent with the rest of the locale. |
| 132 | `simStateNetworkLocked` | Bloqueio de operador | Identifies the carrier-lock state more clearly. |
| 137 | `simStateCardRestricted` | Cartão com restrições | Uses a natural phrase for the restricted-card status. |
| 144 | `dataStateHandoverInProgress` | Transferência de ligação em curso (handover) | Clarifies the cellular handover operation, which was otherwise ambiguous. |
| 147 | `bluetoothSupportedLabel` | Compatível com Bluetooth | More natural wording for feature support. |
| 162 | `bluetoothProfileHeadset` | Auscultadores com microfone | Clarifies that the Headset profile covers both audio output and microphone input. |
| 171 | `gpsProviderLabel` | Fornecedor de localização GPS | Identifies the type of location provider. |
| 172 | `networkProviderLabel` | Fornecedor de localização por rede | Avoids confusing the location provider with an internet service provider. |
| 174 | `fusedProviderLabel` | Fornecedor de localização combinada | Clarifies the fused location provider concept. |
| 184 | `bearingLabel` | Rumo (°) | Uses appropriate navigation terminology. |
| 185 | `fixTimeLabel` | Hora do registo da posição | Clarifies the time associated with the positioning fix. |
| 190 | `satellitesUsedLabel` | Utilizados no cálculo da posição | Accurately explains which satellites were used for the GNSS fix. |

### Glossary corrections and terminology consistency

| Line | ARB key | Recommended European Portuguese translation | Reason |
|---:|---|---|---|
| 226 | `glossaryDefaultDataSim` | Identifica o SIM ou eSIM que o Android utiliza por predefinição para os dados móveis. Na secção «Visão geral», é apresentado o nome desse SIM; aqui indica-se se esta subscrição é a predefinida. | Clarifies the two display contexts and uses consistent mobile-data terminology. |
| 227 | `glossaryTransports` | Os tipos de ligação de rede utilizados, como Wi-Fi, rede móvel, Ethernet, VPN ou Bluetooth. | Avoids repeated wording and matches the cellular transport label. |
| 228 | `glossaryInternetCapability` | Indica se o Android considera que esta rede pode aceder à internet. | Avoids literal phrasing and distinguishes capability from validated connectivity. |
| 229 | `glossaryValidatedInternet` | Indica se o Android confirmou que esta rede dispõe de acesso efetivo à internet. | Clarifies what was actually verified. |
| 231 | `glossaryMetered` | Indica se o consumo de dados nesta rede é contabilizado e pode ser descontado do plafond contratado ou implicar custos adicionais. | Accurately explains metered usage using European Portuguese telecommunications vocabulary. |
| 238 | `glossaryPrivateDnsHostname` | O nome de anfitrião do servidor DNS privado, caso o Android esteja a utilizá-lo. | Preserves the technical hostname concept. |
| 239 | `glossaryHttpProxy` | O proxy HTTP utilizado pelo Android nesta rede, se existir. No caso de uma ligação direta, é apresentado «Não disponível». | Clarifies that Not available is a UI value. |
| 245 | `glossaryWifiSignalStrength` | Intensidade do sinal em dBm (decibéis em relação a um miliwatt). Os valores mais próximos de 0 indicam um sinal mais forte; por exemplo, −40 dBm indica um sinal mais forte do que −80 dBm. | Clarifies that the values represent signal strength. |
| 247 | `glossaryReceiveLinkSpeed` | A velocidade atual de receção (descarregamento) da ligação Wi-Fi, em megabits por segundo. | Improves technical word order and readability. |
| 248 | `glossaryTransmitLinkSpeed` | A velocidade atual de transmissão (carregamento) da ligação Wi-Fi, em megabits por segundo. | Improves technical word order and readability. |
| 254 | `glossaryCellularDataEnabled` | Indica se os dados móveis estão ativados para a subscrição predefinida de dados móveis. | Matches the revised subscription label. |
| 258 | `glossarySimSlot` | O índice lógico da ranhura do cartão SIM indicado pelo Android para esta subscrição. Não corresponde necessariamente ao suporte físico do cartão SIM. | Corrects ranura and replaces the less suitable tray terminology. |
| 260 | `glossaryMcc` | Código do país da rede móvel (MCC): número de três algarismos que identifica o país da rede de origem do SIM. | Consistent MCC terminology and European Portuguese wording. |
| 268 | `glossarySignalLevel` | O nível geral de intensidade do sinal indicado pelo Android, normalmente entre 0 (sem sinal) e 4 (sinal forte). | Makes the scale and its end points unambiguous. |
| 274 | `glossaryLocationServices` | Indica se os serviços de localização estão ativados nas definições do Android. | Replaces literal switch terminology with idiomatic Android wording. |
| 275 | `glossaryGpsProvider` | O fornecedor de localização GPS utiliza sinais de satélite para determinar a posição com precisão. | Clarifies the purpose of the GPS provider. |
| 276 | `glossaryNetworkProvider` | O fornecedor de localização por rede está ativo. Estima a posição a partir de sinais Wi-Fi e de rede móvel. | Consistent location-provider terminology. |
| 277 | `glossaryPassiveProvider` | O fornecedor passivo de localização recebe atualizações de localização de outras aplicações sem as solicitar diretamente. | Avoids the ambiguous reference to requesting its own updates. |
| 278 | `glossaryEnabledProviders` | Os fornecedores de localização atualmente autorizados pelo Android a fornecer informações de localização. | Corrects the grammatical construction. |
| 279 | `glossaryProvider` | O fornecedor de localização que determinou esta posição, como GPS, por rede, passivo ou combinado. | Aligns the description with the location-provider terminology. |
| 282 | `glossaryAccuracy` | Raio estimado de incerteza horizontal, em metros. Quanto menor for o valor, maior é a precisão. | More accurately describes the horizontal accuracy radius. |
| 288 | `glossarySatellitesUsed` | O número de satélites GNSS visíveis utilizados para calcular a última posição. | Restores the explicit GNSS context present in the English source. |
| 293 | `glossaryTransportCellular` | A rede móvel utiliza a infraestrutura de rádio de um operador para chamadas e dados móveis. | Avoids repetition and clearly identifies the network infrastructure. |
| 294 | `glossaryTransportEthernet` | Ethernet é uma ligação de rede por cabo. Nos telemóveis, é muitas vezes efetuada através de USB-C ou de uma base de ligação. | Clarifies the meaning of a dock. |
| 296 | `glossaryTransportBluetooth` | Bluetooth é uma tecnologia sem fios de curto alcance. O Android pode utilizá-la para aceder à rede através da partilha de ligação por Bluetooth ou de uma rede de área pessoal (PAN). | Clarifies tethering and personal area networking. |
| 298 | `glossaryTransportLowPan` | LoWPAN é uma rede sem fios de área pessoal de baixo consumo de energia, utilizada em pequenas redes IoT. | Corrects the source terminology. |
| 300 | `glossaryTransportSatellite` | As redes por satélite utilizam ligações via satélite para assegurar a conectividade, frequentemente em zonas remotas. | Replaces awkward literal phrasing with natural European Portuguese wording. |
| 301 | `glossaryTransportThread` | Thread é um protocolo de rede em malha de baixo consumo de energia para dispositivos de domótica. O Android pode utilizá-lo como transporte IPv6. | Uses idiomatic European Portuguese smart-home terminology. |
| 303 | `glossaryBand5Ghz` | A banda de 5 GHz é mais rápida do que a de 2,4 GHz e tem menos interferências, mas o seu alcance é menor. | Corrects the comparative construction. |
| 312 | `glossarySecurityOpen` | Uma rede Wi-Fi aberta não utiliza cifragem nem exige uma palavra-passe, pelo que dispositivos próximos poderão observar o tráfego. | Improves security terminology and avoids awkward wording. |
| 313 | `glossarySecurityWep` | WEP é uma norma de cifragem Wi-Fi obsoleta e insegura, que pode ser facilmente comprometida. | Replaces a literal and unnatural expression with technical security vocabulary. |
| 314 | `glossarySecurityPsk` | WPA/WPA2-PSK utiliza uma palavra-passe partilhada. O WPA2 oferece maior segurança do que o WPA original. | Clarifies the security comparison. |
| 316 | `glossarySecuritySae` | WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger as palavras-passe contra tentativas offline de as descobrir. | Preserves the official acronym expansion and clarifies offline password guessing. |
| 321 | `glossarySecurityEapWpa3Enterprise` | WPA3-Enterprise utiliza autenticação EAP com criptografia mais robusta para redes empresariais. | Replaces an overly literal security comparison. |
| 322 | `glossarySecurityEapWpa3Enterprise192Bit` | WPA3-Enterprise de 192 bits é um modo WPA3-Enterprise que oferece um nível de segurança criptográfica de 192 bits. | Corrects the grammatical construction and improves cryptographic terminology. |
| 323 | `glossarySecurityPasspointR1R2` | As versões 1 e 2 do Wi-Fi Passpoint (Hotspot 2.0) permitem roaming automático e seguro entre os pontos de acesso participantes. | Corrects the missing grammatical connection between the product name and release numbers. |
| 324 | `glossarySecurityPasspointR3` | A versão 3 do Wi-Fi Passpoint acrescenta funcionalidades de segurança e privacidade para o roaming automático entre pontos de acesso. | Corrects the grammatical construction for release 3. |
| 326 | `glossarySimTypeEsim` | Um eSIM é um chip SIM integrado e reprogramável. Os perfis do operador são descarregados em vez de ser necessário substituir um cartão. | Clarifies the process of downloading operator profiles rather than replacing cards. |
| 328 | `glossarySimStateAbsent` | Não foi detetado nenhum cartão SIM nessa ranhura. | Corrects ranura to ranhura. |
| 329 | `glossarySimStatePinRequired` | O SIM está bloqueado e é necessário introduzir o PIN para o desbloquear. | Clarifies the required user action. |
| 330 | `glossarySimStatePukRequired` | O SIM foi bloqueado após demasiadas tentativas com um PIN incorreto e necessita do código PUK do operador. | Corrects the unnatural phrasing. |
| 331 | `glossarySimStateNetworkLocked` | O SIM está bloqueado de modo a só poder ser utilizado na rede de um operador específico. | Clarifies exactly what the carrier lock restricts. |
| 332 | `glossarySimStateReady` | O SIM está pronto a ser utilizado. | Natural European Portuguese wording. |
| 333 | `glossarySimStateNotReady` | O SIM está presente, mas ainda não está pronto, por exemplo, durante a inicialização. | Corrects punctuation and unnatural phrasing. |
| 336 | `glossarySimStateCardRestricted` | O SIM está sujeito a restrições impostas pelo operador. | More idiomatic wording for a restricted SIM. |
| 342 | `glossaryDataStateHandover` | A ligação de dados móveis está a ser transferida entre diferentes tecnologias de rede ou células. | Uses technically precise wording for cellular handover. |
| 347 | `glossaryNetworkTypeHsdpa` | HSDPA (High Speed Downlink Packet Access) permite descarregamentos mais rápidos nas redes 3G UMTS. | Replaces the unnatural literal verb. |
| 348 | `glossaryNetworkTypeHsupa` | HSUPA (High Speed Uplink Packet Access) permite carregamentos mais rápidos nas redes 3G UMTS. | Replaces the unnatural literal verb. |
| 355 | `glossaryNetworkTypeIwlan` | IWLAN (Interworking WLAN) é utilizado para disponibilizar serviços móveis, como chamadas através de Wi-Fi. | Improves clarity and eliminates repeated wording. |
| 358 | `glossaryNetworkTypeGprs` | GPRS (General Packet Radio Service) é uma das primeiras tecnologias de dados móveis 2G. | Natural Portuguese wording for an early technology. |
| 365 | `glossaryProfileHeadset` | O perfil de auscultadores com microfone transmite o áudio e os sinais do microfone. | Matches the corrected Headset label and eliminates repetition. |
| 376 | `glossaryConstellationQzss` | QZSS (Quasi-Zenith Satellite System) é o sistema japonês de navegação por satélite que melhora a cobertura do GPS no Japão e na região Ásia-Pacífico. | Preserves the full system name. |
| 381 | `glossaryFusedProvider` | O fornecedor de localização combinada integra sinais de GPS, Wi-Fi, rede móvel e sensores para estimar a posição de forma eficiente. | Matches the revised provider label and clarifies the signal sources. |
| 382 | `glossaryAndroidVersion` | A versão do Android indicada por este dispositivo. As versões mais recentes disponibilizam mais dados, mas as regras de permissões e as restrições dos fabricantes continuam a variar. | Clarifies the device-reported version and vendor restrictions. |
| 384 | `glossarySecurityPatch` | A data da atualização de segurança do Android. Uma atualização antiga pode explicar limitações ou alterações no comportamento do dispositivo. | Matches the revised security update label. |
| 385 | `glossaryWifiHardware` | Indica se este dispositivo dispõe de hardware Wi-Fi. Se a resposta for «Não», os campos de Wi-Fi continuam a apresentar «Não disponível». | Clarifies that No and Not available are UI values. |
| 386 | `glossaryTelephonyHardware` | Indica se este dispositivo dispõe de hardware de rede móvel. Se a resposta for «Não», os campos do SIM e dos dados móveis continuam a apresentar «Não disponível». | Clarifies UI values and matches the Wi-Fi explanation. |
| 392 | `glossaryAverageCn0` | Relação média entre a potência da portadora e a densidade espectral de potência do ruído (C/N0) dos satélites visíveis, em dB-Hz. Os valores mais elevados indicam um sinal de melhor qualidade. | Accurately describes the carrier-to-noise-density ratio. |
| 393 | `glossaryConstellationAverageCn0` | Relação C/N0 média de cada constelação de satélites. Os valores mais elevados indicam um sinal de melhor qualidade para esse sistema. | Uses terminology consistent with the C/N0 definition. |
| 394 | `glossaryMockLocation` | Indica se a localização foi fornecida por uma aplicação de localização simulada, em vez de hardware real. As localizações simuladas são úteis para testes, mas não representam necessariamente a posição real do dispositivo. | Improves grammatical flow and clearly describes mock location. |

### European Portuguese fluency and UI localization

| Line | ARB key | Recommended European Portuguese translation | Reason |
|---:|---|---|---|
| 106 | `wifiPermissionRationale` | É necessária a permissão de acesso à localização para consultar os detalhes da ligação Wi-Fi. | More idiomatic explanation of the required permission. |
| 107 | `wifiLocationServicesMessage` | Os serviços de localização estão desativados; o Android pode ocultar o nome da rede. | Uses the standard wording for disabled services. |
| 108 | `wifiPreciseLocationMessage` | É necessária a permissão de acesso à localização precisa para consultar o nome da rede Wi-Fi. | Clarifies why the permission is required. |
| 146 | `phonePermissionRationale` | É necessária a permissão de acesso ao estado do telemóvel para consultar as informações do SIM e da rede móvel. | More idiomatic wording and European Portuguese vocabulary. |
| 169 | `bluetoothPermissionRationale` | É necessária a permissão de acesso a dispositivos próximos para consultar as informações de Bluetooth. | Clarifies the purpose of the nearby-devices permission. |
| 203 | `locationPermissionRationale` | É necessária a permissão de acesso à localização para consultar a posição do dispositivo. | Avoids unnecessary repetition. |
| 204 | `preciseLocationRationale` | É necessária a permissão de acesso à localização precisa para consultar os dados dos satélites GNSS. | Improves the permission explanation. |
| 205 | `externalIpDescription` | O IP externo não é consultado automaticamente. Prima o botão para consultar os endereços públicos IPv4 e IPv6 através do serviço ipify.org. Este serviço receberá o seu endereço IP. | Uses natural wording and retains the privacy disclosure and user-initiated behavior. |
| 213 | `externalIpNoIpv6` | Indisponível — não existe ligação IPv6 ou ocorreu um erro no pedido. | Clarifies both possible reasons for the result. |
| 219 | `languageDirectionNote` | Os idiomas que se escrevem da direita para a esquerda invertem a direção da interface. | More accurate and natural description of right-to-left layout. |
| 246 | `glossaryLinkSpeed` | A velocidade atual da ligação Wi-Fi entre o telemóvel e o ponto de acesso, em megabits por segundo. | Uses the usual European Portuguese name for the mobile device. |
| 335 | `glossarySimStateCardIoError` | O telemóvel não conseguiu comunicar com o cartão SIM. | Uses idiomatic European Portuguese terminology. |
| 338 | `glossaryDataStateConnecting` | O telemóvel está a estabelecer uma ligação de dados móveis. | Uses idiomatic European Portuguese terminology. |
| 341 | `glossaryDataStateDisconnecting` | O telemóvel está a terminar a ligação de dados móveis. | Uses idiomatic European Portuguese terminology. |
| 263 | `glossaryRoaming` | Indica se o telemóvel está atualmente registado numa rede diferente da rede de origem do SIM. | Clarifies the meaning of roaming and uses idiomatic European Portuguese terminology. |
| 371 | `glossaryProfileSap` | SAP (SIM Access Profile) permite que um automóvel ou outro dispositivo utilize o SIM do telemóvel para efetuar chamadas. | Uses idiomatic European Portuguese terminology. |

## Issues inherited from the English source (follow-up)

| Issue | Affected keys | Recommendation |
|---|---|---|
| LoWPAN is incorrectly expanded as Low-Power WAN | `transportLowPan`, `glossaryTransportLowPan` | Correct the English template and all other affected localizations. LoWPAN refers to low-power wireless personal area networking, not LPWAN. |
| C/N0 definition could be clearer | `glossaryAverageCn0` | Clarify that it is the ratio of carrier power to noise power spectral density. |
| eSIM capability vs. activation | `esimCapableLabel`, `glossaryEsimCapable` | Verify whether the underlying code checks capability, availability, or activation before changing the description. This ambiguity was deliberately not altered. |

### Terminology references

- [Android Help — advanced network settings (European Portuguese)](https://support.google.com/android/answer/9654714?hl=pt-PT): context for metered network settings.
- [Apple Support — Dual SIM (European Portuguese)](https://support.apple.com/pt-pt/109318): ranhura do cartão SIM terminology.
- [Android NetworkCapabilities API reference](https://developer.android.com/reference/android/net/NetworkCapabilities): network transport and capability semantics.
- [RFC 4944](https://www.rfc-editor.org/rfc/rfc4944): IPv6 over low-power wireless personal area networks.
- [Android GnssStatus API reference](https://developer.android.com/reference/android/location/GnssStatus): C/N0 measurement in dB-Hz.

## Validation

| Check | Result |
|---|---|
| Localized messages | 392/392 |
| Missing / extra message keys | 0 / 0 |
| Duplicate top-level keys | 0 |
| Messages containing placeholders | 11 |
| Placeholder mismatches | 0 |
| Locale identifier | `pt` (unchanged) |
| JSON syntax | Valid |
| Existing message values changed | 103 |
| Key order | Preserved |

Static validation was performed on the ARB resources. This change has not been compiled, regenerated with Flutter's localization tooling, or visually checked in the Android application. Before merging, maintainers should run the project's localization generation, analyzer, and tests, and check the affected labels for layout or truncation issues.

Suggested PR title: **Improve European Portuguese localization and networking terminology**
