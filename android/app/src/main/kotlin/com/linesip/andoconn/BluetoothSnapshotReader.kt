package com.linesip.andoconn

import android.Manifest
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build

/**
 * Reads Bluetooth adapter state and devices exposed by public APIs.
 *
 * Android 12 (API 31) introduced the runtime `BLUETOOTH_CONNECT` permission.
 * Before that, the legacy `BLUETOOTH` permission is granted at install time, so
 * only API 31+ shows a permission notice. Device names, types, and profiles are
 * included; hardware MAC addresses are intentionally omitted.
 */
class BluetoothSnapshotReader(private val context: Context) {
    private val bluetoothManager =
        context.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager

    /** Returns the `bluetooth` section map parsed by `BluetoothSnapshot.fromMap`. */
    fun readSnapshot(): Map<String, Any?> {
        val adapter = try {
            bluetoothManager?.adapter
        } catch (exception: Exception) {
            null
        }
        if (adapter == null) {
            return mapOf(
                "supported" to false,
                "enabled" to null,
                "bondedDevices" to emptyList<Map<String, Any?>>(),
                "connectedDevices" to emptyList<Map<String, Any?>>(),
            )
        }

        val permissionRequired = Build.VERSION.SDK_INT >= Build.VERSION_CODES.S
        val permissionGranted = !permissionRequired || context.checkSelfPermission(
            Manifest.permission.BLUETOOTH_CONNECT,
        ) == PackageManager.PERMISSION_GRANTED
        if (!permissionGranted) {
            return mapOf(
                "supported" to true,
                "enabled" to null,
                "bondedDevices" to emptyList<Map<String, Any?>>(),
                "connectedDevices" to emptyList<Map<String, Any?>>(),
            )
        }

        val isEnabled = try {
            adapter.isEnabled
        } catch (exception: Exception) {
            null
        }
        if (isEnabled != true) {
            return mapOf(
                "supported" to true,
                "enabled" to isEnabled,
                "bondedDevices" to emptyList<Map<String, Any?>>(),
                "connectedDevices" to emptyList<Map<String, Any?>>(),
            )
        }

        val bondedDevices = try {
            adapter.bondedDevices
                .sortedBy { device -> readDeviceName(device) ?: "" }
                .map { device ->
                    mapOf(
                        "name" to readDeviceName(device),
                        "type" to readDeviceTypeToken(device),
                    )
                }
        } catch (exception: Exception) {
            emptyList()
        }

        // Query only already-connected profile services; this never starts a scan.
        val connectedDevices = mutableListOf<Map<String, Any?>>()
        PROFILES.forEach { (profile, profileName) ->
            val devices = try {
                bluetoothManager?.getConnectedDevices(profile) ?: emptyList()
            } catch (exception: Exception) {
                emptyList()
            }
            devices.forEach { device ->
                connectedDevices.add(
                    mapOf(
                        "profile" to profileName,
                        "name" to readDeviceName(device),
                    ),
                )
            }
        }

        return mapOf(
            "supported" to true,
            "enabled" to isEnabled,
            "bondedDevices" to bondedDevices,
            "connectedDevices" to connectedDevices,
        )
    }

    private fun readDeviceName(device: BluetoothDevice): String? {
        return try {
            device.name?.takeIf { it.isNotBlank() }
        } catch (exception: Exception) {
            null
        }
    }

    private fun readDeviceTypeToken(device: BluetoothDevice): String? {
        return try {
            when (device.type) {
                BluetoothDevice.DEVICE_TYPE_CLASSIC -> "CLASSIC"
                BluetoothDevice.DEVICE_TYPE_LE -> "LOW_ENERGY"
                BluetoothDevice.DEVICE_TYPE_DUAL -> "DUAL"
                BluetoothDevice.DEVICE_TYPE_UNKNOWN -> "UNKNOWN"
                else -> null
            }
        } catch (exception: Exception) {
            null
        }
    }

    companion object {
        // Profile identifiers sent to the Dart UI as stable tokens.
        private val PROFILES = listOf(
            BluetoothProfile.HEADSET to "HEADSET",
            BluetoothProfile.A2DP to "A2DP",
            BluetoothProfile.HEALTH to "HEALTH",
            BluetoothProfile.GATT to "GATT",
            BluetoothProfile.GATT_SERVER to "GATT_SERVER",
            BluetoothProfile.HID_DEVICE to "HID_DEVICE",
            BluetoothProfile.SAP to "SAP",
        )
    }
}
