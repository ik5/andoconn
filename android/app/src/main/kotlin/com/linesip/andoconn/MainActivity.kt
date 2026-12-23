package com.linesip.andoconn

import android.Manifest
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * The single Flutter activity for AndoConn.
 *
 * Flutter's Dart UI cannot call Android framework APIs directly. This activity
 * bridges the two sides with a [MethodChannel] named `com.linesip.andoconn/connectivity`:
 *
 * - `getSnapshot` returns the latest [ConnectivitySnapshotReader.readSnapshot] map.
 * - `requestPermission` shows Android's runtime permission dialog for a named group.
 * - `openAppSettings` opens this app's system settings page.
 * - `getThemeMode` / `setThemeMode` read and save the system/light/dark choice.
 * - `getLanguageCode` / `setLanguageCode` read and save the interface language.
 * - `getAppVersion` returns the Android version name shown in the drawer.
 *
 * It also forwards resume/pause and permission-result events to
 * [ConnectivitySnapshotReader] so GNSS callbacks follow the activity lifecycle.
 */
class MainActivity : FlutterActivity() {
    private var connectivitySnapshotReader: ConnectivitySnapshotReader? = null
    private var pendingPermissionResult: MethodChannel.Result? = null

    /**
     * Registers the method-call handler once Flutter's engine is ready.
     * The returned maps/lists contain only types supported by the standard
     * method channel codec (null, bool, int, double, String, List, Map).
     */
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val reader = ConnectivitySnapshotReader(applicationContext)
        connectivitySnapshotReader = reader

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CONNECTIVITY_CHANNEL,
        ).setMethodCallHandler { call, result ->
            when (call.method) {
                "getSnapshot" -> result.success(reader.readSnapshot())
                "requestPermission" -> {
                    val permissionGroup = call.argument<String>("group")
                    if (permissionGroup == null) {
                        result.error(
                            "INVALID_ARGUMENT",
                            "Permission group is required.",
                            null,
                        )
                        return@setMethodCallHandler
                    }
                    requestPermissionGroup(permissionGroup, result)
                }
                "openAppSettings" -> {
                    openAppSettings()
                    result.success(null)
                }
                "getThemeMode" -> result.success(readThemeMode())
                "setThemeMode" -> {
                    val mode = call.argument<String>("mode")
                    if (mode != null && mode in THEME_MODES) {
                        saveThemeMode(mode)
                        result.success(null)
                    } else {
                        result.error(
                            "INVALID_ARGUMENT",
                            "Unknown theme mode: $mode",
                            null,
                        )
                    }
                }
                "getAppVersion" -> result.success(readAppVersion())
                "getLanguageCode" -> result.success(readLanguageCode())
                "setLanguageCode" -> {
                    val code = call.argument<String>("code")
                    if (code != null && code in LANGUAGE_CODES) {
                        saveLanguageCode(code)
                        result.success(null)
                    } else {
                        result.error(
                            "INVALID_ARGUMENT",
                            "Unknown language code: $code",
                            null,
                        )
                    }
                }
                else -> result.notImplemented()
            }
        }
    }

    override fun onResume() {
        super.onResume()
        connectivitySnapshotReader?.onResume()
    }

    override fun onPause() {
        connectivitySnapshotReader?.onPause()
        super.onPause()
    }

    /**
     * Requests every missing runtime permission for [permissionGroup] and
     * completes [result] with whether all requested permissions were granted.
     *
     * Only one Android permission dialog can be pending at a time, so a second
     * call while one is open returns a channel error instead of dropping the
     * first caller's result.
     */
    private fun requestPermissionGroup(
        permissionGroup: String,
        result: MethodChannel.Result,
    ) {
        val permissions = permissionsForGroup(permissionGroup)
        if (permissions == null) {
            result.error(
                "INVALID_ARGUMENT",
                "Unknown permission group: $permissionGroup",
                null,
            )
            return
        }

        if (permissions.isEmpty() ||
            permissions.all { checkSelfPermission(it) == PackageManager.PERMISSION_GRANTED }
        ) {
            result.success(true)
            return
        }

        if (pendingPermissionResult != null) {
            result.error(
                "REQUEST_IN_PROGRESS",
                "Another permission request is already in progress.",
                null,
            )
            return
        }

        pendingPermissionResult = result
        requestPermissions(permissions, PERMISSION_REQUEST_CODE)
    }

    /**
     * Maps Dart's permission-group names to Android manifest permissions.
     * Returns `null` for an unknown group so the caller can report an error.
     */
    private fun permissionsForGroup(permissionGroup: String): Array<String>? {
        return when (permissionGroup) {
            "location" -> arrayOf(
                Manifest.permission.ACCESS_FINE_LOCATION,
                Manifest.permission.ACCESS_COARSE_LOCATION,
            )
            "phoneState" -> arrayOf(Manifest.permission.READ_PHONE_STATE)
            "bluetoothConnect" -> if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                arrayOf(Manifest.permission.BLUETOOTH_CONNECT)
            } else {
                emptyArray()
            }
            else -> null
        }
    }

    /**
     * Completes the pending permission request and lets the reader react to a
     * possible fine-location grant/revocation.
     */
    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray,
    ) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
        if (requestCode != PERMISSION_REQUEST_CODE) {
            return
        }

        val allGranted = grantResults.isNotEmpty() &&
            grantResults.all { it == PackageManager.PERMISSION_GRANTED }
        pendingPermissionResult?.success(allGranted)
        pendingPermissionResult = null
        connectivitySnapshotReader?.onPermissionStateChanged()
    }

    private fun openAppSettings() {
        val intent = Intent(
            Settings.ACTION_APPLICATION_DETAILS_SETTINGS,
            Uri.parse("package:$packageName"),
        ).apply {
            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
        }
        startActivity(intent)
    }

    private fun readThemeMode(): String {
        val savedMode = getSharedPreferences(PREFERENCES_NAME, MODE_PRIVATE)
            .getString(THEME_MODE_KEY, THEME_MODE_SYSTEM)
        return if (savedMode != null && savedMode in THEME_MODES) {
            savedMode
        } else {
            THEME_MODE_SYSTEM
        }
    }

    private fun saveThemeMode(mode: String) {
        getSharedPreferences(PREFERENCES_NAME, MODE_PRIVATE)
            .edit()
            .putString(THEME_MODE_KEY, mode)
            .apply()
    }

    private fun readAppVersion(): String? {
        return try {
            packageManager.getPackageInfo(packageName, 0).versionName
        } catch (exception: Exception) {
            null
        }
    }

    private fun readLanguageCode(): String {
        val savedCode = getSharedPreferences(PREFERENCES_NAME, MODE_PRIVATE)
            .getString(LANGUAGE_CODE_KEY, LANGUAGE_CODE_ENGLISH)
        return if (savedCode != null && savedCode in LANGUAGE_CODES) {
            savedCode
        } else {
            LANGUAGE_CODE_ENGLISH
        }
    }

    private fun saveLanguageCode(code: String) {
        getSharedPreferences(PREFERENCES_NAME, MODE_PRIVATE)
            .edit()
            .putString(LANGUAGE_CODE_KEY, code)
            .apply()
    }

    companion object {
        private const val CONNECTIVITY_CHANNEL = "com.linesip.andoconn/connectivity"
        private const val PERMISSION_REQUEST_CODE = 4721
        private const val PREFERENCES_NAME = "andoconn_preferences"
        private const val THEME_MODE_KEY = "theme_mode"
        private const val THEME_MODE_SYSTEM = "system"
        private const val THEME_MODE_LIGHT = "light"
        private const val THEME_MODE_DARK = "dark"
        private val THEME_MODES = setOf(
            THEME_MODE_SYSTEM,
            THEME_MODE_LIGHT,
            THEME_MODE_DARK,
        )
        private const val LANGUAGE_CODE_KEY = "language_code"
        private const val LANGUAGE_CODE_ENGLISH = "en"
        private val LANGUAGE_CODES = setOf(
            "en",
            "he",
            "ar",
            "es",
            "ro",
            "pt",
            "pt_BR",
            "ru",
            "uk",
        )
    }
}
