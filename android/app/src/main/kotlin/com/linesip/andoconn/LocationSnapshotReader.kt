package com.linesip.andoconn

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.GnssStatus
import android.location.Location
import android.location.LocationManager
import android.os.Build
import android.os.Handler
import android.os.Looper

/**
 * Reads location provider flags, last known fixes, and live GNSS satellite counts.
 *
 * GNSS updates are delivered through a callback instead of a one-shot getter.
 * Android requires `ACCESS_FINE_LOCATION` for that callback, so the callback is
 * registered only while the permission is granted and the activity is resumed.
 * Satellite counts are cleared whenever the callback is unregistered (including
 * when permission is revoked) so stale location data is never returned later.
 */
class LocationSnapshotReader(private val context: Context) {
    private val locationManager =
        context.getSystemService(Context.LOCATION_SERVICE) as? LocationManager
    private var gnssCallback: GnssStatus.Callback? = null
    private var isGnssCallbackRegistered = false
    private var gnssSatelliteCount: Int? = null
    private var gnssUsedInFixCount: Int? = null
    private val gnssConstellationCounts = linkedMapOf<String, Int>()
    private var gnssAverageCn0DbHz: Double? = null
    private val gnssConstellationAverageCn0 = linkedMapOf<String, Double>()

    /**
     * Registers the GNSS callback when fine location is granted, or disconnects
     * and clears GNSS state when it is not. Safe to call repeatedly.
     */
    fun refreshGnssRegistration() {
        val manager = locationManager ?: return
        val hasFineLocationPermission = context.checkSelfPermission(
            Manifest.permission.ACCESS_FINE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED

        if (!hasFineLocationPermission) {
            unregisterGnssCallback()
            return
        }
        if (isGnssCallbackRegistered) {
            return
        }

        val callback = object : GnssStatus.Callback() {
            override fun onSatelliteStatusChanged(status: GnssStatus) {
                updateGnssStatus(status)
            }
        }
        try {
            val registered = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                manager.registerGnssStatusCallback(context.mainExecutor, callback)
            } else {
                manager.registerGnssStatusCallback(callback, Handler(Looper.getMainLooper()))
            }
            if (registered) {
                gnssCallback = callback
                isGnssCallbackRegistered = true
            }
        } catch (exception: Exception) {
            gnssCallback = null
            isGnssCallbackRegistered = false
        }
    }

    fun pause() {
        unregisterGnssCallback()
    }

    private fun unregisterGnssCallback() {
        val callback = gnssCallback
        if (callback != null) {
            try {
                locationManager?.unregisterGnssStatusCallback(callback)
            } catch (exception: Exception) {
                // The callback is already unusable; clearing state below is enough.
            }
        }
        gnssCallback = null
        isGnssCallbackRegistered = false
        clearGnssStatus()
    }

    /**
     * Drops cached satellite counts so a permission denial, pause, or restart
     * cannot show values from an earlier callback.
     */
    private fun clearGnssStatus() {
        gnssSatelliteCount = null
        gnssUsedInFixCount = null
        gnssConstellationCounts.clear()
        gnssAverageCn0DbHz = null
        gnssConstellationAverageCn0.clear()
    }

    private fun updateGnssStatus(status: GnssStatus) {
        // GnssStatus exposes satellite data by index. Count used-in-fix satellites
        // and group all visible satellites by constellation for the UI.
        var usedInFix = 0
        val constellationCounts = linkedMapOf<String, Int>()
        val constellationCn0Sums = linkedMapOf<String, Double>()
        var cn0Sum = 0.0
        for (satelliteIndex in 0 until status.satelliteCount) {
            if (status.usedInFix(satelliteIndex)) {
                usedInFix += 1
            }
            val constellationName = readConstellationName(
                status.getConstellationType(satelliteIndex),
            )
            constellationCounts[constellationName] =
                (constellationCounts[constellationName] ?: 0) + 1
            val cn0DbHz = status.getCn0DbHz(satelliteIndex).toDouble()
            cn0Sum += cn0DbHz
            constellationCn0Sums[constellationName] =
                (constellationCn0Sums[constellationName] ?: 0.0) + cn0DbHz
        }
        gnssSatelliteCount = status.satelliteCount
        gnssUsedInFixCount = usedInFix
        gnssConstellationCounts.clear()
        gnssConstellationCounts.putAll(constellationCounts)
        gnssAverageCn0DbHz = if (status.satelliteCount > 0) {
            cn0Sum / status.satelliteCount
        } else {
            null
        }
        gnssConstellationAverageCn0.clear()
        constellationCn0Sums.forEach { (constellationName, cn0Sums) ->
            val satellites = constellationCounts[constellationName] ?: 0
            if (satellites > 0) {
                gnssConstellationAverageCn0[constellationName] =
                    cn0Sums / satellites
            }
        }
    }

    private fun readConstellationName(constellationType: Int): String {
        return when (constellationType) {
            GnssStatus.CONSTELLATION_GPS -> "GPS"
            GnssStatus.CONSTELLATION_GLONASS -> "GLONASS"
            GnssStatus.CONSTELLATION_BEIDOU -> "BEIDOU"
            GnssStatus.CONSTELLATION_GALILEO -> "GALILEO"
            GnssStatus.CONSTELLATION_QZSS -> "QZSS"
            GnssStatus.CONSTELLATION_SBAS -> "SBAS"
            GnssStatus.CONSTELLATION_IRNSS -> "NAVIC"
            GnssStatus.CONSTELLATION_UNKNOWN -> "UNKNOWN"
            else -> "OTHER"
        }
    }

    /** Returns the location section map expected by Dart. */
    fun readSnapshot(): Map<String, Any?> {
        refreshGnssRegistration()
        val manager = locationManager
        if (manager == null) {
            return mapOf(
                "locationEnabled" to null,
                "gpsProviderEnabled" to null,
                "networkProviderEnabled" to null,
                "passiveProviderEnabled" to null,
                "providers" to emptyList<String>(),
                "locations" to emptyList<Map<String, Any?>>(),
                "gnss" to null,
            )
        }

        val locationEnabled = try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                manager.isLocationEnabled
            } else {
                manager.isProviderEnabled(LocationManager.GPS_PROVIDER) ||
                    manager.isProviderEnabled(LocationManager.NETWORK_PROVIDER)
            }
        } catch (exception: Exception) {
            null
        }
        val providers = try {
            manager.getProviders(true)
        } catch (exception: Exception) {
            emptyList()
        }
        val gpsProviderEnabled = readProviderEnabled(manager, LocationManager.GPS_PROVIDER)
        val networkProviderEnabled = readProviderEnabled(
            manager,
            LocationManager.NETWORK_PROVIDER,
        )
        val passiveProviderEnabled = readProviderEnabled(
            manager,
            LocationManager.PASSIVE_PROVIDER,
        )

        val hasLocationPermission = context.checkSelfPermission(
            Manifest.permission.ACCESS_FINE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED || context.checkSelfPermission(
            Manifest.permission.ACCESS_COARSE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED
        val locations = if (hasLocationPermission) {
            readLastKnownLocations(manager, providers)
        } else {
            emptyList()
        }

        val gnss = gnssSatelliteCount?.let { satelliteCount ->
            mapOf(
                "satelliteCount" to satelliteCount,
                "usedInFixCount" to (gnssUsedInFixCount ?: 0),
                "constellationCounts" to LinkedHashMap(gnssConstellationCounts),
                "averageCn0DbHz" to gnssAverageCn0DbHz,
                "constellationAverageCn0DbHz" to
                    LinkedHashMap(gnssConstellationAverageCn0),
            )
        }

        return mapOf(
            "locationEnabled" to locationEnabled,
            "gpsProviderEnabled" to gpsProviderEnabled,
            "networkProviderEnabled" to networkProviderEnabled,
            "passiveProviderEnabled" to passiveProviderEnabled,
            "providers" to providers,
            "locations" to locations,
            "gnss" to gnss,
        )
    }

    private fun readProviderEnabled(manager: LocationManager, provider: String): Boolean? {
        return try {
            manager.isProviderEnabled(provider)
        } catch (exception: Exception) {
            null
        }
    }

    private fun readLastKnownLocations(
        manager: LocationManager,
        providers: List<String>,
    ): List<Map<String, Any?>> {
        val providerNames = (providers + listOf(
            LocationManager.GPS_PROVIDER,
            LocationManager.NETWORK_PROVIDER,
            LocationManager.PASSIVE_PROVIDER,
        )).distinct()
        val locations = mutableListOf<Map<String, Any?>>()
        providerNames.forEach { provider ->
            val location: Location? = try {
                manager.getLastKnownLocation(provider)
            } catch (exception: Exception) {
                null
            }
            if (location != null) {
                locations.add(readLocation(location))
            }
        }
        return locations.sortedByDescending { it["timestampMillis"] as? Long ?: 0L }
    }

    private fun readLocation(location: Location): Map<String, Any?> {
        val mocked = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            location.isMock
        } else {
            @Suppress("DEPRECATION")
            location.isFromMockProvider
        }
        return mapOf(
            "provider" to location.provider,
            "latitude" to location.latitude,
            "longitude" to location.longitude,
            "accuracyMeters" to if (location.hasAccuracy()) location.accuracy.toDouble() else null,
            "altitudeMeters" to if (location.hasAltitude()) location.altitude else null,
            "speedMetersPerSecond" to if (location.hasSpeed()) location.speed.toDouble() else null,
            "bearingDegrees" to if (location.hasBearing()) location.bearing.toDouble() else null,
            "timestampMillis" to location.time,
            "mocked" to mocked,
        )
    }
}
