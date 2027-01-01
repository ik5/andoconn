# AndoConn — Improve Spanish localization (es)

## Summary

This pull request improves the Spanish localization in `lib/l10n/app_es.arb`. It addresses inaccurate or overly literal translations, inconsistent network and telecommunications terminology, grammatical agreement, and UI readability while preserving all message identifiers and placeholders. Existing valid Spanish translations and the project's existing regional register are retained.

- Corrected or refined 75 existing message values. No messages were added or deleted.
- Preserved the original key order, locale identifier, and file formatting.
- Checked all 392 localized messages against the English template.
- Preserved all 11 messages with placeholders.
- No changes were made to English or other translations, generated Dart files, or application logic.

Source: [Spanish ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_es.arb), compared against [English ARB](https://github.com/ik5/andoconn/blob/main/lib/l10n/app_en.arb).

Reviewed original Spanish blob SHA: `7614f52335a23595d94b3c1b6726b4dcecbf1d64`.
Reviewed English blob SHA: `3c3e12c2337391b6475707b9ebf857b0e0f7c422`.

## Changes

The tables below list the exact proposed values in Spanish. Line numbers refer to the reviewed original file. Technical corrections and readability improvements are both included; not every change represents a mistranslation.

### Technical terminology and translation corrections

| Line | ARB key | Recommended Spanish translation | Reason |
|---:|---|---|---|
| 19 | `defaultDataSubscriptionLabel` | Suscripción predeterminada para datos móviles | Clarifies the purpose of the subscription and uses natural Spanish word order. |
| 20 | `defaultDataSimLabel` | SIM predeterminada para datos móviles | Explicitly identifies the SIM selected for mobile data. |
| 39 | `transportsLabel` | Tipos de transporte | Clarifies that the field lists network transport types. |
| 43 | `transportLowPan` | Red de área personal de bajo consumo (LoWPAN) | Corrects the confusion between LoWPAN and LPWAN inherited from the source. |
| 45 | `internetCapabilityLabel` | Capacidad de acceso a internet | Makes the Android network capability unambiguous. |
| 46 | `validatedCapabilityLabel` | Acceso a internet verificado | Clarifies that connectivity has been verified, rather than the internet itself. |
| 48 | `meteredLabel` | Red de uso medido | Uses the established Android Spanish terminology for a metered network. |
| 81 | `wifiPreciseLocationMessage` | Se necesita permiso de ubicación precisa para consultar el nombre de la red Wi-Fi. | Clarifies why the permission is required. |
| 88 | `mobileCountryCodeLabel` | Código del país de la red móvil (MCC) | Clarifies that the code identifies the mobile network's country. |
| 95 | `dataStateLabel` | Estado de la conexión de datos | Indicates the state of the mobile-data connection, rather than the data. |
| 104 | `simStateNetworkLocked` | Bloqueo de operador | Identifies the carrier-lock state more clearly. |
| 106 | `simStateNotReady` | Aún no está lista | Corrects the unnatural abbreviated phrasing. |
| 110 | `simStateUnknown` | Desconocida | Matches the feminine gender of tarjeta SIM, as in the other SIM status labels. |
| 116 | `dataStateHandoverInProgress` | Traspaso de conexión en curso | Makes explicit which handover is taking place while retaining Spanish telecommunications terminology. |
| 119 | `bluetoothSupportedLabel` | Compatible con Bluetooth | More natural wording for feature support. |
| 142 | `fusedProviderLabel` | Proveedor de ubicación combinada | Uses established Spanish terminology for fused location. |
| 158 | `satellitesUsedLabel` | Usados para calcular la posición | Accurately explains which satellites were used for the GNSS fix. |
| 78 | `wifiSecurityEapWpa3Enterprise192Bit` | WPA3-Enterprise de 192 bits | Corrects the Spanish grammatical construction while retaining the protocol name. |

### Glossary corrections and terminology consistency

| Line | ARB key | Recommended Spanish translation | Reason |
|---:|---|---|---|
| 187 | `glossaryDefaultDataSim` | Identifica la SIM o eSIM que Android usa de forma predeterminada para los datos móviles. En la sección «Resumen» se muestra el nombre de esa SIM; aquí se indica si esta suscripción es la predeterminada. | Clarifies the two display contexts and uses consistent mobile-data terminology. |
| 188 | `glossaryTransports` | Los tipos de enlace de red utilizados, como Wi-Fi, red móvil, Ethernet, VPN o Bluetooth. | Avoids redundant phrasing and matches the cellular transport label. |
| 189 | `glossaryInternetCapability` | Indica si Android considera que esta red puede acceder a internet. | Avoids literal wording and distinguishes capability from validated connectivity. |
| 190 | `glossaryValidatedInternet` | Indica si Android ha comprobado que esta red dispone de acceso efectivo a internet. | Clarifies what was actually verified. |
| 192 | `glossaryMetered` | Indica si la red se considera de uso medido, es decir, si el consumo de datos puede computar para un límite o generar cargos adicionales. | Uses Android terminology and explains possible data limits and charges. |
| 193 | `glossaryInterfaceName` | La interfaz de red del sistema utilizada para esta conexión, como wlan0 para Wi-Fi o rmnet0 para la red móvil. | Clarifies the mobile-network reference. |
| 208 | `glossaryReceiveLinkSpeed` | La velocidad actual de recepción (descarga) del enlace Wi-Fi, en megabits por segundo. | Improves technical word order and readability. |
| 209 | `glossaryTransmitLinkSpeed` | La velocidad actual de transmisión (subida) del enlace Wi-Fi, en megabits por segundo. | Improves technical word order and readability. |
| 215 | `glossaryCellularDataEnabled` | Indica si los datos móviles están activados para la suscripción predeterminada de datos móviles. | Matches the revised subscription label. |
| 219 | `glossarySimSlot` | El índice lógico de la ranura SIM que Android indica para esta suscripción. No tiene por qué coincidir con la bandeja física de la tarjeta SIM. | More natural and precise SIM-slot wording. |
| 221 | `glossaryMcc` | Código del país de la red móvil (MCC): número de tres cifras que identifica el país de la red de origen de la SIM. | Consistent MCC terminology. |
| 235 | `glossaryLocationServices` | Indica si los servicios de ubicación están activados en los ajustes de Android. | Replaces literal switch terminology with idiomatic Android wording. |
| 236 | `glossaryGpsProvider` | El proveedor de ubicación GPS utiliza señales de satélite para determinar la posición con precisión. | Clarifies the purpose rather than leaving an unnatural sentence fragment. |
| 239 | `glossaryEnabledProviders` | Los proveedores de ubicación que Android autoriza actualmente a suministrar información de ubicación. | Corrects the grammatical construction. |
| 240 | `glossaryProvider` | El proveedor de ubicación que determinó esta posición, como GPS, red, pasivo o de ubicación combinada. | Matches the fused-provider terminology. |
| 243 | `glossaryAccuracy` | Radio estimado de incertidumbre horizontal, en metros. Cuanto menor es el valor, mayor es la precisión. | More accurately describes the horizontal accuracy radius. |
| 249 | `glossarySatellitesUsed` | El número de satélites GNSS visibles utilizados para calcular la última posición. | Restores the explicit GNSS context present in the English source. |
| 254 | `glossaryTransportCellular` | La red móvil utiliza la infraestructura de radio de un operador para las llamadas y los datos móviles. | Avoids repetitive wording and clearly identifies the network infrastructure. |
| 255 | `glossaryTransportEthernet` | Ethernet es una conexión de red por cable, que en los teléfonos suele realizarse mediante USB-C o una base de conexión. | Clarifies the reference to a dock. |
| 257 | `glossaryTransportBluetooth` | Bluetooth es una tecnología inalámbrica de corto alcance. Android puede utilizarla para acceder a la red mediante el anclaje por Bluetooth o una red de área personal (PAN). | Clarifies tethering and personal area networking. |
| 259 | `glossaryTransportLowPan` | LoWPAN es una red inalámbrica de área personal de bajo consumo de energía, utilizada en pequeñas redes IoT. | Corrects the source terminology. |
| 264 | `glossaryBand5Ghz` | La banda de 5 GHz es más rápida que la de 2,4 GHz y tiene menos interferencias, pero su alcance es menor. | Corrects the awkward comparative construction. |
| 274 | `glossarySecurityWep` | WEP es un estándar de cifrado Wi-Fi obsoleto e inseguro que se puede vulnerar fácilmente. | Replaces the overly literal expression with established security vocabulary. |
| 275 | `glossarySecurityPsk` | WPA/WPA2-PSK utiliza una contraseña compartida. WPA2 ofrece mayor seguridad que el WPA original. | Clarifies the meaning of stronger security. |
| 277 | `glossarySecuritySae` | WPA3-Personal utiliza SAE (Simultaneous Authentication of Equals) para proteger las contraseñas frente a intentos de averiguarlas sin conexión. | Preserves the official acronym expansion and clarifies offline password guessing. |
| 282 | `glossarySecurityEapWpa3Enterprise` | WPA3-Enterprise utiliza la autenticación EAP con criptografía más robusta para redes empresariales. | Replaces an overly literal security comparison. |
| 283 | `glossarySecurityEapWpa3Enterprise192Bit` | WPA3-Enterprise de 192 bits es un modo de WPA3-Enterprise que ofrece un nivel de seguridad criptográfica de 192 bits. | Corrects the grammatical construction and improves the cryptographic terminology. |
| 284 | `glossarySecurityPasspointR1R2` | Las versiones 1 y 2 de Wi-Fi Passpoint (Hotspot 2.0) permiten la itinerancia automática y segura entre los puntos de acceso participantes. | Corrects the missing grammatical connection between the product name and release numbers. |
| 285 | `glossarySecurityPasspointR3` | La versión 3 de Wi-Fi Passpoint añade funciones de seguridad y privacidad para la itinerancia automática entre puntos de acceso. | Corrects the grammatical construction for release 3. |
| 287 | `glossarySimTypeEsim` | Una eSIM es un chip SIM integrado y reprogramable. Los perfiles del operador se descargan en lugar de tener que cambiar la tarjeta. | Eliminates redundancy in the explanation of embedded SIMs. |
| 292 | `glossarySimStateNetworkLocked` | La SIM está bloqueada para que solo pueda utilizarse en la red de un operador específico. | Clarifies exactly what the carrier lock restricts. |
| 294 | `glossarySimStateNotReady` | La SIM está presente, pero aún no está lista, por ejemplo, mientras se inicializa. | Restores missing verb and punctuation. |
| 303 | `glossaryDataStateHandover` | La conexión de datos móviles se está transfiriendo entre distintas tecnologías de red o celdas. | Uses technically precise wording for a handover. |
| 306 | `glossaryNetworkTypeHspap` | HSPA+ es una tecnología de datos 3G evolucionada, más rápida que HSPA convencional. | Avoids an awkward grammatical agreement. |
| 314 | `glossaryNetworkTypeEvdo0` | EVDO 0 (Evolution-Data Optimized, revisión 0) es una de las primeras variantes del estándar de datos CDMA 3G. | Replaces the literal temporal adjective with natural technical wording. |
| 316 | `glossaryNetworkTypeIwlan` | IWLAN (Interworking WLAN) se utiliza para ofrecer servicios móviles, como las llamadas a través de Wi-Fi. | Improves clarity and eliminates repeated wording. |
| 318 | `glossaryNetworkTypeEdge` | EDGE (Enhanced Data rates for GSM Evolution) es una tecnología de datos móviles 2,5G sobre GSM. | Preserves the mobile-data meaning and uses the Spanish decimal separator. |
| 319 | `glossaryNetworkTypeGprs` | GPRS (General Packet Radio Service) es una de las primeras tecnologías de datos móviles 2G. | Natural Spanish wording for an early technology. |
| 322 | `glossaryNetworkType1xRtt` | 1xRTT es CDMA2000 1x, una tecnología de datos CDMA 2,5G/3G. | Uses the Spanish decimal separator consistently. |
| 326 | `glossaryProfileHeadset` | El perfil de auriculares transmite el audio y las señales del micrófono. | Avoids redundant wording. |
| 328 | `glossaryProfileHealth` | El perfil Health (Salud) lo utilizan los dispositivos médicos Bluetooth. | Connects the official profile name with the translated UI label. |
| 337 | `glossaryConstellationQzss` | QZSS (Quasi-Zenith Satellite System) es el sistema de satélites cuasicenitales de Japón, que mejora la cobertura del GPS en Japón y en la región de Asia-Pacífico. | Preserves the full official name and improves Spanish capitalization, spelling, and grammatical flow. |
| 342 | `glossaryFusedProvider` | El proveedor de ubicación combinada integra señales de GPS, Wi-Fi, redes móviles y sensores para estimar la posición de forma eficiente. | Matches the revised provider label and clarifies the signal sources. |
| 343 | `glossaryAndroidVersion` | La versión de Android indicada por este dispositivo. Las versiones más recientes proporcionan más datos, pero las reglas de permisos y las restricciones de los fabricantes siguen variando. | Clarifies the device-reported version and vendor restrictions. |
| 346 | `glossaryWifiHardware` | Indica si este dispositivo dispone de hardware Wi-Fi. Si la respuesta es «No», los campos de Wi-Fi siguen mostrando «No disponible». | Clarifies that No and Not available are UI values. |
| 347 | `glossaryTelephonyHardware` | Indica si este dispositivo dispone de hardware de telefonía móvil. Si la respuesta es «No», los campos de SIM y datos móviles siguen mostrando «No disponible». | Clarifies UI values and matches the Wi-Fi explanation. |
| 352 | `glossaryUpstreamBandwidth` | Ancho de banda de subida estimado por Android para esta red, en kilobits por segundo. Es una estimación, no una prueba de velocidad. | Uses the same terminology as the upload bandwidth label and avoids mixing subida and carga. |
| 353 | `glossaryAverageCn0` | Relación media entre la potencia de la portadora y la densidad espectral de potencia del ruido (C/N0) de los satélites visibles, en dB-Hz. Los valores más altos indican una señal de mejor calidad. | Accurately describes the carrier-to-noise-density ratio. |
| 354 | `glossaryConstellationAverageCn0` | Relación C/N0 media de cada constelación de satélites. Los valores más altos indican una señal de mejor calidad para ese sistema. | Uses terminology consistent with the C/N0 definition. |
| 355 | `glossaryMockLocation` | Indica si esta ubicación procede de una aplicación de ubicación simulada en lugar de hardware real. Las ubicaciones simuladas son útiles para las pruebas, pero no representan necesariamente la ubicación real del dispositivo. | Improves grammatical flow and clearly describes mock location. |

### Spanish fluency and UI localization

| Line | ARB key | Recommended Spanish translation | Reason |
|---:|---|---|---|
| 118 | `phonePermissionRationale` | Se necesita permiso para consultar el estado del teléfono y obtener información de la SIM y la red móvil. | More idiomatic explanation of the required Android permission. |
| 137 | `bluetoothPermissionRationale` | Se necesita permiso de acceso a dispositivos cercanos para consultar los detalles de Bluetooth. | Clarifies the purpose of the nearby-devices permission. |
| 164 | `locationPermissionRationale` | Se necesita permiso de ubicación para consultar la posición del dispositivo. | Avoids unnecessary repetition. |
| 165 | `preciseLocationRationale` | Se necesita permiso de ubicación precisa para consultar los datos de los satélites GNSS. | Improves the permission explanation. |
| 166 | `externalIpDescription` | La IP externa no se consulta automáticamente. Pulsa el botón para consultar las direcciones públicas IPv4 e IPv6 mediante ipify.org. Este servicio recibirá tu dirección IP. | Uses natural wording and retains the privacy disclosure and user-initiated behavior. |
| 174 | `externalIpNoIpv6` | No disponible: no hay conexión IPv6 o se produjo un error en la solicitud. | Clarifies both possible reasons for the result. |
| 180 | `languageDirectionNote` | Los idiomas que se escriben de derecha a izquierda invierten la dirección del diseño. | More accurate and natural description of right-to-left layout. |

## Issues inherited from the English source (follow-up)

| Issue | Affected keys | Recommendation |
|---|---|---|
| LoWPAN is incorrectly expanded as Low-Power WAN | `transportLowPan`, `glossaryTransportLowPan` | Correct the English template and all other affected localizations. LoWPAN refers to low-power wireless personal area networking, not LPWAN. |
| C/N0 definition could be clearer | `glossaryAverageCn0` | Clarify that it is the ratio of carrier power to noise power spectral density. |
| eSIM capability vs. activation | `esimCapableLabel`, `glossaryEsimCapable` | Verify whether the underlying code checks capability, availability, or activation before changing the description. This ambiguity was deliberately not altered. |

### Terminology references

- [Android Help — advanced network settings (Spanish)](https://support.google.com/android/answer/9654714?hl=es): metered network terminology.
- [Google Play services release notes (Spanish)](https://developers.google.com/android/guides/releases?hl=es-419): fused location provider terminology.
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
| Locale identifier | `es` |
| JSON syntax | Valid |
| Existing message values changed | 75 |
| Key order | Preserved |

Static validation was performed on the ARB resources. This change has not been compiled, regenerated with Flutter's localization tooling, or visually checked in the Android application. Before merging, maintainers should run the project's localization generation, analyzer, and tests, and check the affected labels for layout or truncation issues.

Suggested PR title: **Improve Spanish localization and networking terminology**
