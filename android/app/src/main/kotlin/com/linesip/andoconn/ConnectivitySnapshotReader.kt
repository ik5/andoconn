package com.linesip.andoconn

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.wifi.ScanResult
import android.net.wifi.WifiInfo
import android.net.wifi.WifiManager
import android.os.Build
import android.provider.Settings
import android.telephony.SubscriptionManager
import android.telephony.euicc.EuiccManager
import java.net.NetworkInterface
import java.util.Collections

/**
 * Reads the non-cellular parts of the AndoConn snapshot for [context].
 *
 * Android's Java/Kotlin APIs return objects such as [NetworkCapabilities] and
 * [android.net.LinkProperties]. This class converts them into plain maps and
 * lists that Dart can receive over the platform channel. A missing or denied
 * field is represented by `null` or an empty list instead of an exception, so
 * one restricted area cannot stop the rest of the dashboard from loading.
 *
 * [MainActivity] owns one instance and calls [onResume], [onPause], and
 * [onPermissionStateChanged] when the matching Android lifecycle or permission
 * events happen.
 */
class ConnectivitySnapshotReader(private val context: Context) {
    private val connectivityManager =
        context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
    private val locationSnapshotReader = LocationSnapshotReader(context)

    /** Returns every section expected by `ConnectivitySnapshot.fromMap` in Dart. */
    fun readSnapshot(): Map<String, Any?> {
        locationSnapshotReader.refreshGnssRegistration()
        return mapOf(
            "permissions" to readPermissionSnapshot(),
            "overview" to readMapSafely { readOverview() },
            "networkInterfaces" to readNetworkInterfacesSafely {
                readNetworkInterfaces()
            },
            "wifi" to readMapSafely { readWirelessNetworkSnapshot() },
            "cellular" to readMapSafely {
                CellularSnapshotReader(context).readSnapshot()
            },
            "bluetooth" to readMapSafely {
                BluetoothSnapshotReader(context).readSnapshot()
            },
            "location" to readMapSafely { locationSnapshotReader.readSnapshot() },
        )
    }

    private fun readMapSafely(reader: () -> Map<String, Any?>): Map<String, Any?> {
        return try {
            reader()
        } catch (exception: Exception) {
            emptyMap()
        }
    }

    private fun readNetworkInterfacesSafely(
        reader: () -> List<Map<String, Any?>>,
    ): List<Map<String, Any?>> {
        return try {
            reader()
        } catch (exception: Exception) {
            emptyList()
        }
    }

    fun onResume() {
        locationSnapshotReader.refreshGnssRegistration()
    }

    fun onPause() {
        locationSnapshotReader.pause()
    }

    fun onPermissionStateChanged() {
        locationSnapshotReader.refreshGnssRegistration()
    }

    private fun readPermissionSnapshot(): Map<String, Any?> {
        return mapOf(
            "fineLocationGranted" to isPermissionGranted(Manifest.permission.ACCESS_FINE_LOCATION),
            "coarseLocationGranted" to isPermissionGranted(Manifest.permission.ACCESS_COARSE_LOCATION),
            "phoneStateGranted" to isPermissionGranted(Manifest.permission.READ_PHONE_STATE),
            "bluetoothConnectRequired" to (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S),
            "bluetoothConnectGranted" to (
                Build.VERSION.SDK_INT < Build.VERSION_CODES.S ||
                    isPermissionGranted(Manifest.permission.BLUETOOTH_CONNECT)
                ),
        )
    }

    private fun isPermissionGranted(permission: String): Boolean {
        return context.checkSelfPermission(permission) == PackageManager.PERMISSION_GRANTED
    }

    private fun readOverview(): Map<String, Any?> {
        val defaultNetwork = connectivityManager.activeNetwork
        val orderedNetworks = buildList {
            if (defaultNetwork != null) {
                add(defaultNetwork)
            }
            connectivityManager.allNetworks
                .filter { it != defaultNetwork }
                .forEach { add(it) }
        }
        val networkSnapshots = orderedNetworks.map { network ->
            readNetworkSnapshot(network, network == defaultNetwork)
        }
        // Keep one failing section isolated: the Dart side then shows that
        // section's fields as unavailable while other sections still work.
        val defaultDataSubscriptionId = try {
            SubscriptionManager.getDefaultDataSubscriptionId()
                .takeIf { it != SubscriptionManager.INVALID_SUBSCRIPTION_ID }
        } catch (exception: Exception) {
            null
        }

        return mapOf(
            "airplaneMode" to (
                Settings.Global.getInt(
                    context.contentResolver,
                    Settings.Global.AIRPLANE_MODE_ON,
                    0,
                ) == 1
                ),
            "dataSaverEnabled" to (
                connectivityManager.restrictBackgroundStatus ==
                    ConnectivityManager.RESTRICT_BACKGROUND_STATUS_ENABLED
                ),
            "defaultNetwork" to networkSnapshots.firstOrNull { it["isDefault"] == true },
            "networks" to networkSnapshots,
            "defaultDataSubscriptionId" to defaultDataSubscriptionId,
            "androidVersion" to Build.VERSION.RELEASE,
            "apiLevel" to Build.VERSION.SDK_INT,
            "securityPatchLevel" to if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                Build.VERSION.SECURITY_PATCH
            } else {
                null
            },
            "deviceFeatures" to readDeviceFeatures(),
        )
    }

    /**
     * Reports which major Android features exist on this device.
     *
     * The dashboard uses this to explain missing sections: a device without
     * telephony hardware can never show SIM rows, so "Not available" there is
     * expected rather than a bug. eSIM capability uses [EuiccManager.isEnabled]
     * (Android 9 / API 28+) and never reads the EID or any profile identifier.
     */
    private fun readDeviceFeatures(): Map<String, Any?> {
        val packageManager = context.packageManager
        val esimCapable = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            try {
                (context.getSystemService(Context.EUICC_SERVICE) as? EuiccManager)?.isEnabled
            } catch (exception: Exception) {
                null
            }
        } else {
            null
        }
        return mapOf(
            "wifi" to packageManager.hasSystemFeature(PackageManager.FEATURE_WIFI),
            "telephony" to packageManager.hasSystemFeature(PackageManager.FEATURE_TELEPHONY),
            "bluetooth" to packageManager.hasSystemFeature(PackageManager.FEATURE_BLUETOOTH),
            "gps" to packageManager.hasSystemFeature(PackageManager.FEATURE_LOCATION_GPS),
            "esim" to esimCapable,
        )
    }

    private fun readNetworkSnapshot(network: Network, isDefault: Boolean): Map<String, Any?> {
        val capabilities = connectivityManager.getNetworkCapabilities(network)
        val linkProperties = connectivityManager.getLinkProperties(network)

        val linkAddresses = linkProperties?.linkAddresses
            ?.map { linkAddress ->
                "${linkAddress.address.hostAddress}/${linkAddress.prefixLength}"
            }
            ?: emptyList()
        val routes = linkProperties?.routes
            ?.map { route ->
                val destination = route.destination?.let { prefix ->
                    prefix.address?.hostAddress?.let { address ->
                        "$address/${prefix.prefixLength}"
                    }
                }
                mapOf(
                    "destination" to destination,
                    "gateway" to route.gateway?.hostAddress,
                    "interfaceName" to route.getInterface(),
                )
            }
            ?: emptyList()
        val dnsServers = linkProperties?.dnsServers
            ?.mapNotNull { it.hostAddress }
            ?: emptyList()
        val searchDomains = linkProperties?.domains
            ?.split(",")
            ?.map { it.trim() }
            ?.filter { it.isNotEmpty() }
            ?: emptyList()
        val privateDnsActive = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            linkProperties?.isPrivateDnsActive
        } else {
            null
        }
        val privateDnsHostname = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            linkProperties?.privateDnsServerName
        } else {
            null
        }
        val httpProxy = linkProperties?.httpProxy?.let { proxy ->
            if (!proxy.host.isNullOrBlank() && proxy.port > 0) {
                "${proxy.host}:${proxy.port}"
            } else {
                null
            }
        }

        return mapOf(
            "isDefault" to isDefault,
            "interfaceName" to linkProperties?.interfaceName,
            "transports" to readTransportNames(capabilities),
            "internet" to capabilities?.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET),
            "validated" to capabilities?.hasCapability(NetworkCapabilities.NET_CAPABILITY_VALIDATED),
            "captivePortal" to capabilities?.hasCapability(
                NetworkCapabilities.NET_CAPABILITY_CAPTIVE_PORTAL,
            ),
            "metered" to capabilities?.let {
                !it.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_METERED)
            },
            "linkAddresses" to linkAddresses,
            "routes" to routes,
            "dnsServers" to dnsServers,
            "searchDomains" to searchDomains,
            "privateDnsActive" to privateDnsActive,
            "privateDnsHostname" to privateDnsHostname,
            "httpProxy" to httpProxy,
            "downstreamBandwidthKbps" to capabilities?.linkDownstreamBandwidthKbps,
            "upstreamBandwidthKbps" to capabilities?.linkUpstreamBandwidthKbps,
        )
    }

    private fun readTransportNames(capabilities: NetworkCapabilities?): List<String> {
        if (capabilities == null) {
            return emptyList()
        }
        val transportNames = mutableListOf<String>()
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_WIFI)) {
            transportNames.add("WIFI")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR)) {
            transportNames.add("CELLULAR")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET)) {
            transportNames.add("ETHERNET")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_VPN)) {
            transportNames.add("VPN")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_BLUETOOTH)) {
            transportNames.add("BLUETOOTH")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_WIFI_AWARE)) {
            transportNames.add("WIFI_AWARE")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_LOWPAN)) {
            transportNames.add("LOWPAN")
        }
        if (capabilities.hasTransport(NetworkCapabilities.TRANSPORT_USB)) {
            transportNames.add("USB")
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.VANILLA_ICE_CREAM &&
            capabilities.hasTransport(NetworkCapabilities.TRANSPORT_SATELLITE)
        ) {
            transportNames.add("SATELLITE")
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA &&
            capabilities.hasTransport(NetworkCapabilities.TRANSPORT_THREAD)
        ) {
            transportNames.add("THREAD")
        }
        return transportNames
    }

    private fun readNetworkInterfaces(): List<Map<String, Any?>> {
        return try {
            val interfaces = NetworkInterface.getNetworkInterfaces()
                ?.let { Collections.list(it) }
                ?: emptyList()
            interfaces.sortedBy { it.name }.map { networkInterface ->
                val addresses = try {
                    Collections.list(networkInterface.inetAddresses)
                        .mapNotNull { it.hostAddress }
                } catch (exception: Exception) {
                    emptyList()
                }
                val isUp = try {
                    networkInterface.isUp
                } catch (exception: Exception) {
                    null
                }
                val maximumTransmissionUnit = try {
                    networkInterface.mtu
                } catch (exception: Exception) {
                    null
                }
                mapOf(
                    "name" to networkInterface.name,
                    "isUp" to isUp,
                    "maximumTransmissionUnit" to maximumTransmissionUnit,
                    "addresses" to addresses,
                )
            }
        } catch (exception: Exception) {
            emptyList()
        }
    }

    private fun readWirelessNetworkSnapshot(): Map<String, Any?> {
        val wifiManager = context.applicationContext
            .getSystemService(Context.WIFI_SERVICE) as? WifiManager
            ?: return emptyMap()
        val isEnabled = try {
            wifiManager.isWifiEnabled
        } catch (exception: SecurityException) {
            null
        }
        if (isEnabled != true) {
            return mapOf("enabled" to isEnabled)
        }
        val wifiInfo = readActiveWifiInfo(wifiManager)
            ?: return mapOf("enabled" to isEnabled)

        val rawNetworkName = wifiInfo.ssid
        val networkName = rawNetworkName
            ?.takeIf {
                it.isNotBlank() &&
                    it != WifiManager.UNKNOWN_SSID &&
                    it != "\"${WifiManager.UNKNOWN_SSID}\""
            }
            ?.removeSurrounding("\"")
            ?.takeIf { it.isNotBlank() }
        val signalStrengthDbm = wifiInfo.rssi.takeIf { it > INVALID_RSSI }
        val linkSpeedMbps = wifiInfo.linkSpeed.takeIf { it > 0 }
        val receiveLinkSpeedMbps = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            wifiInfo.rxLinkSpeedMbps.takeIf { it > 0 }
        } else {
            null
        }
        val transmitLinkSpeedMbps = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            wifiInfo.txLinkSpeedMbps.takeIf { it > 0 }
        } else {
            null
        }
        val frequencyMhz = wifiInfo.frequency.takeIf { it > 0 }
        val channel = frequencyMhz?.let { readWirelessChannel(it) }
        val band = frequencyMhz?.let { readWirelessBand(it) }
        val standard = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            readWirelessStandard(wifiInfo.wifiStandard)
        } else {
            null
        }
        val securityType = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            readWirelessSecurityType(wifiInfo.currentSecurityType)
        } else {
            null
        }

        return mapOf(
            "enabled" to isEnabled,
            "networkName" to networkName,
            "signalStrengthDbm" to signalStrengthDbm,
            "linkSpeedMbps" to linkSpeedMbps,
            "receiveLinkSpeedMbps" to receiveLinkSpeedMbps,
            "transmitLinkSpeedMbps" to transmitLinkSpeedMbps,
            "frequencyMhz" to frequencyMhz,
            "channel" to channel,
            "band" to band,
            "standard" to standard,
            "securityType" to securityType,
        )
    }

    /**
     * Returns the active Wi-Fi connection info, or `null` when it cannot be read.
     *
     * Android 12 (API 31) deprecated `WifiManager.connectionInfo` and exposes
     * the active network's Wi-Fi info through `NetworkCapabilities.transportInfo`.
     * We intentionally inspect only `activeNetwork`, not every network in
     * `allNetworks`, so this dashboard never picks another network's Wi-Fi info.
     * `connectionInfo` remains a best-effort fallback for older Android versions
     * and for setups such as a VPN that make the active network's transport
     * info unavailable.
     */
    private fun readActiveWifiInfo(wifiManager: WifiManager): WifiInfo? {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            val activeNetworkWifiInfo = try {
                connectivityManager.activeNetwork?.let { activeNetwork ->
                    connectivityManager.getNetworkCapabilities(activeNetwork)
                        ?.transportInfo as? WifiInfo
                }
            } catch (exception: Exception) {
                null
            }
            if (activeNetworkWifiInfo != null) {
                return activeNetworkWifiInfo
            }
        }
        return try {
            wifiManager.connectionInfo
        } catch (exception: Exception) {
            null
        }
    }

    private fun readWirelessChannel(frequencyMhz: Int): Int? {
        return when (frequencyMhz) {
            in 2412..2484 -> if (frequencyMhz == 2484) 14 else (frequencyMhz - 2407) / 5
            in 5000..5900 -> (frequencyMhz - 5000) / 5
            in 5955..7125 -> (frequencyMhz - 5950) / 5
            else -> null
        }
    }

    private fun readWirelessBand(frequencyMhz: Int): String? {
        return when (frequencyMhz) {
            in 2400..2500 -> "BAND_2_4_GHZ"
            // Wi-Fi 5 GHz ends at 5925 MHz exclusive; 5925 MHz starts 6 GHz.
            in 4900 until 5925 -> "BAND_5_GHZ"
            in 5925..7125 -> "BAND_6_GHZ"
            in 57000..71000 -> "BAND_60_GHZ"
            else -> null
        }
    }

    private fun readWirelessStandard(standard: Int): String? {
        return when (standard) {
            ScanResult.WIFI_STANDARD_LEGACY -> "LEGACY"
            ScanResult.WIFI_STANDARD_11N -> "11N"
            ScanResult.WIFI_STANDARD_11AC -> "11AC"
            ScanResult.WIFI_STANDARD_11AX -> "11AX"
            ScanResult.WIFI_STANDARD_11AD -> "11AD"
            ScanResult.WIFI_STANDARD_11BE -> "11BE"
            else -> null
        }
    }

    private fun readWirelessSecurityType(securityType: Int): String? {
        return when (securityType) {
            WifiInfo.SECURITY_TYPE_OPEN -> "OPEN"
            WifiInfo.SECURITY_TYPE_WEP -> "WEP"
            WifiInfo.SECURITY_TYPE_PSK -> "PSK"
            WifiInfo.SECURITY_TYPE_EAP -> "EAP"
            WifiInfo.SECURITY_TYPE_SAE -> "SAE"
            WifiInfo.SECURITY_TYPE_OWE -> "OWE"
            WifiInfo.SECURITY_TYPE_OSEN -> "OSEN"
            WifiInfo.SECURITY_TYPE_WAPI_PSK -> "WAPI_PSK"
            WifiInfo.SECURITY_TYPE_WAPI_CERT -> "WAPI_CERT"
            WifiInfo.SECURITY_TYPE_EAP_WPA3_ENTERPRISE -> "EAP_WPA3_ENTERPRISE"
            WifiInfo.SECURITY_TYPE_EAP_WPA3_ENTERPRISE_192_BIT ->
                "EAP_WPA3_ENTERPRISE_192_BIT"
            WifiInfo.SECURITY_TYPE_PASSPOINT_R1_R2 -> "PASSPOINT_R1_R2"
            WifiInfo.SECURITY_TYPE_PASSPOINT_R3 -> "PASSPOINT_R3"
            WifiInfo.SECURITY_TYPE_DPP -> "DPP"
            else -> null
        }
    }

    companion object {
        private const val INVALID_RSSI = -127
    }
}
