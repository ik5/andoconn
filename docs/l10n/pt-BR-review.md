# AndoConn — Improve Brazilian Portuguese localization (pt_BR)

## Summary

This pull request improves the Brazilian Portuguese localization in `lib/l10n/app_pt_BR.arb`. It addresses inaccurate or overly literal translations, inconsistent network and telecommunications terminology, grammatical agreement, and UI readability, while preserving all message identifiers and placeholders.

- Corrected 60 existing message values. No messages were added or deleted.
- Preserved the original key order, locale identifier, and file formatting.
- Checked all 392 localized messages against the English template.
- Preserved all 11 messages with placeholders.
- No changes were made to English or other translations, generated Dart files, or application logic.

Source: [Brazilian Portuguese ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_pt_BR.arb), compared against [English ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_en.arb).

Reviewed original PT-BR blob SHA: `9ba19a78ee169313bd8289eddf1322bcc0f858f4`.
Reviewed English blob SHA: `3c3e12c2337391b6475707b9ebf857b0e0f7c422`.

## Changes

The tables below list the exact proposed values in Brazilian Portuguese. Line numbers refer to the reviewed original file.

### Translation errors and technical terminology

| Line | ARB key | Recommended PT-BR translation | Reason |
|---:|---|---|---|
| 13 | `cellularTitle` | Rede móvel e SIM | Cellular refers to the mobile network, not the handset. |
| 19 | `defaultDataSubscriptionLabel` | Assinatura padrão para dados móveis | Clarifies the role of the default mobile-data subscription. |
| 20 | `defaultDataSimLabel` | SIM padrão para dados móveis | Natural word order and explicit mobile-data context. |
| 39 | `transportsLabel` | Tipos de transporte | Clarifies the network transport types. |
| 40 | `transportCellular` | Rede móvel | Consistent wording for the cellular transport. |
| 42 | `transportLowPan` | Rede pessoal de baixo consumo (LoWPAN) | Corrects the source's confusion between LoWPAN and LPWAN. |
| 44 | `internetCapabilityLabel` | Capacidade de acesso à internet | Clarifies the meaning of internet capability. |
| 47 | `meteredLabel` | Rede com uso de dados contabilizado | Metered describes accounting for data usage, not necessarily a restriction. |
| 84 | `mobileCountryCodeLabel` | Código do país da rede móvel (MCC) | Clarifies the association with the mobile network. |
| 90 | `dataStateLabel` | Status da conexão de dados | The state describes the mobile-data connection, rather than the data. |
| 95 | `simTypePhysicalSim` | SIM físico | Corrects grammatical gender. |
| 99 | `simStateNetworkLocked` | Bloqueado para uma operadora específica | Clarifies the carrier-lock concept. |
| 111 | `dataStateHandoverInProgress` | Handover em andamento | Retains the established telecommunications term. |
| 113 | `phonePermissionRationale` | É necessário conceder a permissão de acesso ao estado do telefone para consultar informações do SIM e da rede móvel. | More idiomatic explanation of the required permission. |
| 114 | `bluetoothSupportedLabel` | Compatível com Bluetooth | More natural wording for supported functionality. |
| 147 | `bearingLabel` | Rumo (°) | Uses appropriate navigation terminology. |
| 153 | `satellitesUsedLabel` | Usados no cálculo da posição | Clarifies what the GNSS fix means. |
| 162 | `externalIpProviderNote` | Serviço: ipify.org (HTTPS, somente por solicitação do usuário) | Conveys opt-in, user-initiated external IP lookup without implying a separate permission dialog. |

### Glossary corrections and consistency

| Line | ARB key | Recommended PT-BR translation | Reason |
|---:|---|---|---|
| 180 | `glossaryDefaultNetwork` | A rede que o Android prefere atualmente para o tráfego de internet, como Wi-Fi ou dados móveis. O valor indica os tipos de transporte utilizados. | More natural wording and terminology consistent with the UI. |
| 183 | `glossaryTransports` | Os tipos de enlace de rede utilizados, como Wi-Fi, rede móvel, Ethernet, VPN ou Bluetooth. | Avoids repetition and uses consistent mobile-network terminology. |
| 184 | `glossaryInternetCapability` | Indica se o Android considera que esta rede é capaz de acessar a internet. | Avoids literal phrasing and clarifies the capability. |
| 187 | `glossaryMetered` | Indica se a rede contabiliza o consumo de dados, que pode estar sujeito a uma franquia ou gerar custos adicionais. | Accurately explains metered usage. |
| 203 | `glossaryReceiveLinkSpeed` | Velocidade atual de recepção (download) da conexão Wi-Fi, em megabits por segundo. | Natural and technically clear wording. |
| 204 | `glossaryTransmitLinkSpeed` | Velocidade atual de transmissão (upload) da conexão Wi-Fi, em megabits por segundo. | Natural and technically clear wording. |
| 210 | `glossaryCellularDataEnabled` | Indica se os dados móveis estão ativados para a assinatura padrão de dados móveis. | Consistent wording for the default mobile-data subscription. |
| 214 | `glossarySimSlot` | Índice lógico do slot do SIM informado pelo Android para esta assinatura. Ele não corresponde necessariamente à bandeja física do cartão SIM. | More natural wording and consistent SIM terminology. |
| 216 | `glossaryMcc` | Código do país da rede móvel (MCC): número de três dígitos que identifica o país da rede de origem do SIM. | Aligns with the corrected MCC label. |
| 287 | `glossarySimStateNetworkLocked` | O SIM está bloqueado para uso em uma rede de uma operadora específica. | Aligns the glossary with the carrier-lock label. |
| 230 | `glossaryLocationServices` | Indica se os serviços de localização estão ativados nas configurações do Android. | Replaces literal switch terminology with idiomatic phrasing. |
| 234 | `glossaryEnabledProviders` | Provedores atualmente autorizados pelo Android a fornecer informações de localização. | Clarifies the provider description. |
| 235 | `glossaryProvider` | O provedor de localização que determinou esta posição, como GPS, rede, passivo ou integrado. | Consistent terminology for the fused provider. |
| 249 | `glossaryTransportCellular` | A rede móvel utiliza os sinais de rádio de uma operadora para realizar chamadas e transmitir dados móveis. | Corrects the subject from the handset to the network. |
| 252 | `glossaryTransportBluetooth` | Bluetooth é uma tecnologia de comunicação sem fio de curto alcance. O Android pode utilizá-la para acessar a rede por meio do compartilhamento de conexão ou de uma rede de área pessoal (PAN). | Clarifies tethering and personal area networking. |
| 254 | `glossaryTransportLowPan` | LoWPAN é uma rede pessoal sem fio de baixo consumo de energia, utilizada principalmente por dispositivos IoT. | Corrects the source terminology. |
| 257 | `glossaryTransportThread` | Thread é um protocolo de rede mesh de baixo consumo de energia destinado a dispositivos de automação residencial. O Android pode utilizá-lo como transporte IPv6. | Uses idiomatic technical terminology. |
| 272 | `glossarySecuritySae` | WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger senhas contra tentativas de descoberta offline. | Preserves the official acronym expansion and clarifies password guessing. |
| 278 | `glossarySecurityEapWpa3Enterprise192Bit` | WPA3-Enterprise de 192 bits é um modo que oferece um nível de segurança criptográfica de 192 bits. | Improves grammatical and technical clarity. |
| 298 | `glossaryDataStateHandover` | A conexão de dados móveis está sendo transferida entre diferentes tecnologias de rede ou células. | Uses idiomatic wording for a handover. |
| 319 | `glossaryDeviceTypeLowEnergy` | Bluetooth LE (Low Energy) é otimizado para dispositivos de baixo consumo de energia, como sensores e dispositivos vestíveis. | Clarifies the meaning of wearables. |
| 332 | `glossaryConstellationQzss` | QZSS (Quasi-Zenith Satellite System) é o sistema japonês de navegação por satélite que melhora a cobertura do GPS no Japão e na região Ásia-Pacífico. | Preserves the full system name. |
| 337 | `glossaryFusedProvider` | O provedor de localização integrada combina sinais de GPS, Wi-Fi, rede móvel e sensores para estimar a posição de forma eficiente. | Aligns the glossary with the updated provider label. |
| 348 | `glossaryAverageCn0` | Relação média entre a potência da portadora e a densidade espectral de potência do ruído (C/N0) dos satélites visíveis, em dB-Hz. Valores maiores indicam melhor qualidade do sinal. | Correctly describes the C/N0 ratio. |
| 350 | `glossaryMockLocation` | Indica se a posição foi fornecida por um aplicativo de localização simulada, em vez de hardware real. Posições simuladas são úteis para testes, mas não representam necessariamente a localização real do dispositivo. | Improves grammar and accurately describes simulated locations. |
| 259 | `glossaryBand5Ghz` | A banda de 5 GHz oferece maior velocidade e menos interferência que a de 2,4 GHz, mas possui menor alcance. | More natural and grammatically complete phrasing. |
| 269 | `glossarySecurityWep` | WEP é um padrão obsoleto e inseguro de criptografia Wi-Fi, que pode ser facilmente comprometido. | Replaces a literal and unnatural expression. |

### Brazilian Portuguese fluency and UI localization

| Line | ARB key | Recommended PT-BR translation | Reason |
|---:|---|---|---|
| 25 | `wifiHardwareLabel` | Hardware de Wi-Fi | More natural wording. |
| 28 | `gpsHardwareLabel` | Hardware de GPS | More natural wording. |
| 32 | `simSlotTitle` | Slot do SIM {number} | Uses consistent SIM terminology and preserves the placeholder. |
| 65 | `receiveLinkSpeedLabel` | Velocidade de recepção (Mbps) | Improves technical terminology. |
| 66 | `transmitLinkSpeedLabel` | Velocidade de transmissão (Mbps) | Improves technical terminology. |
| 77 | `wifiPreciseLocationMessage` | É necessário permitir o acesso à localização precisa para identificar o nome da rede Wi-Fi. | Idiomatic permission message. |
| 82 | `simSlotLabel` | Slot do SIM | More natural word order. |
| 94 | `noSims` | Nenhuma informação sobre o SIM disponível | Improves readability. |
| 101 | `simStateNotReady` | Ainda não está pronto | More concise and natural wording. |
| 126 | `bluetoothDeviceTypeDual` | Modo dual | Uses common technical terminology. |
| 132 | `bluetoothPermissionRationale` | A permissão de acesso a dispositivos próximos é necessária para consultar informações do Bluetooth. | Improves the permission explanation. |
| 137 | `fusedProviderLabel` | Provedor de localização integrada | Clarifies the fused location provider concept. |
| 148 | `fixTimeLabel` | Horário do posicionamento | Clarifies the GNSS positioning time. |
| 160 | `preciseLocationRationale` | É necessário permitir o acesso à localização precisa para consultar informações dos satélites GNSS. | Improves the permission explanation. |
| 169 | `externalIpNoIpv6` | Indisponível — conexão IPv6 inexistente ou falha na solicitação. | More idiomatic error message. |

## Issues inherited from the English source (follow-up)

| Issue | Affected keys | Recommendation |
|---|---|---|
| LoWPAN is incorrectly expanded as Low-Power WAN | `transportLowPan`, `glossaryTransportLowPan` | Correct the English template and all other affected localizations. LoWPAN refers to low-power wireless personal area networking, not LPWAN. |
| C/N0 definition could be clearer | `glossaryAverageCn0` | Clarify that it is the ratio of carrier power to noise power spectral density. |
| eSIM capability vs. activation | `esimCapableLabel`, `glossaryEsimCapable` | Verify whether the underlying code checks capability, availability, or activation before changing the description. This ambiguity was deliberately not altered. |

## Validation

| Check | Result |
|---|---|
| Localized messages | 392/392 |
| Missing / extra message keys | 0 / 0 |
| Duplicate top-level keys | 0 |
| Placeholder mismatches | 0 |
| Locale identifier | `pt_BR` |
| JSON syntax | Valid |
| Existing message values changed | 60 |
| Key order | Preserved |

Static validation was performed on the ARB resources. This change has not been compiled, regenerated with Flutter's localization tooling, or visually checked in the Android application. Before merging, maintainers should run the project's localization generation, analyzer, and tests, and check the affected labels for layout or truncation issues.

Suggested PR title: **Improve Brazilian Portuguese localization and networking terminology**
