package com.linesip.andoconn

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import android.telephony.CellSignalStrength
import android.telephony.CellSignalStrengthCdma
import android.telephony.CellSignalStrengthGsm
import android.telephony.CellSignalStrengthLte
import android.telephony.CellSignalStrengthNr
import android.telephony.CellSignalStrengthTdscdma
import android.telephony.CellSignalStrengthWcdma
import android.telephony.SignalStrength
import android.telephony.SubscriptionInfo
import android.telephony.SubscriptionManager
import android.telephony.TelephonyManager

/**
 * Reads SIM and cellular state exposed by public telephony APIs.
 *
 * The reader deliberately does not access IMEI, IMSI, ICCID, SIM serial numbers,
 * or the phone number. SIM fields require `READ_PHONE_STATE`; without it this
 * reader returns an empty SIM list and `dataEnabled = null` so the UI can show
 * the permission notice.
 */
class CellularSnapshotReader(private val context: Context) {
    private val telephonyManager =
        context.getSystemService(Context.TELEPHONY_SERVICE) as? TelephonyManager
    private val subscriptionManager =
        context.getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE) as? SubscriptionManager

    /** Returns the `cellular` section map parsed by `CellularSnapshot.fromMap`. */
    fun readSnapshot(): Map<String, Any?> {
        val defaultDataSubscriptionId = try {
            SubscriptionManager.getDefaultDataSubscriptionId()
                .takeIf { it != SubscriptionManager.INVALID_SUBSCRIPTION_ID }
        } catch (exception: Exception) {
            null
        }
        val hasPhoneStatePermission = context.checkSelfPermission(
            Manifest.permission.READ_PHONE_STATE,
        ) == PackageManager.PERMISSION_GRANTED

        val result = linkedMapOf<String, Any?>(
            "defaultDataSubscriptionId" to defaultDataSubscriptionId,
            "dataEnabled" to null,
            "sims" to emptyList<Map<String, Any?>>(),
        )
        if (!hasPhoneStatePermission || telephonyManager == null) {
            return result
        }

        val subscriptionInfos = try {
            subscriptionManager?.activeSubscriptionInfoList ?: emptyList()
        } catch (exception: Exception) {
            emptyList()
        }
        // Each subscription is read independently; a vendor-specific failure for
        // one SIM should not hide the other SIMs.
        val sortedSubscriptions = subscriptionInfos.sortedBy { it.simSlotIndex }
        result["sims"] = sortedSubscriptions.mapNotNull { subscriptionInfo ->
            try {
                readSimSnapshot(telephonyManager, subscriptionInfo, defaultDataSubscriptionId)
            } catch (exception: Exception) {
                null
            }
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val dataTelephony = if (defaultDataSubscriptionId != null) {
                try {
                    telephonyManager.createForSubscriptionId(defaultDataSubscriptionId)
                } catch (exception: Exception) {
                    telephonyManager
                }
            } else {
                telephonyManager
            }
            result["dataEnabled"] = try {
                dataTelephony.isDataEnabled
            } catch (exception: Exception) {
                null
            }
        }
        return result
    }

    private fun readSimSnapshot(
        telephonyManager: TelephonyManager,
        subscriptionInfo: SubscriptionInfo,
        defaultDataSubscriptionId: Int?,
    ): Map<String, Any?> {
        val subscriptionId = subscriptionInfo.subscriptionId
        val slotIndex = subscriptionInfo.simSlotIndex
        // SubscriptionInfo.isEmbedded() was added in Android 9 (API 28).
        val isEmbedded = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            try {
                subscriptionInfo.isEmbedded
            } catch (exception: Exception) {
                null
            }
        } else {
            null
        }
        val subscriptionTelephony = try {
            telephonyManager.createForSubscriptionId(subscriptionId)
        } catch (exception: Exception) {
            null
        }
        val effectiveTelephony = subscriptionTelephony ?: telephonyManager

        val simState = try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                telephonyManager.getSimState(slotIndex)
            } else {
                telephonyManager.simState
            }
        } catch (exception: Exception) {
            null
        }
        val dataNetworkType = try {
            effectiveTelephony.dataNetworkType
        } catch (exception: Exception) {
            null
        }
        val voiceNetworkType = try {
            effectiveTelephony.voiceNetworkType
        } catch (exception: Exception) {
            null
        }
        val dataState = try {
            effectiveTelephony.dataState
        } catch (exception: Exception) {
            null
        }
        // TelephonyManager.getSignalStrength() was added in Android 9 (API 28).
        val signalStrength: SignalStrength? = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            try {
                effectiveTelephony.signalStrength
            } catch (exception: Exception) {
                null
            }
        } else {
            null
        }
        val signalStrengthDbm = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                signalStrength?.cellSignalStrengths
                    ?.firstOrNull()
                    ?.dbm
                    ?.takeIf { it < 0 }
            } catch (exception: Exception) {
                null
            }
        } else {
            null
        }
        val signalStrengths = readCellSignalStrengths(signalStrength)
        // SubscriptionInfo.getMccString()/getMncString() were added in API 29.
        val mobileCountryCode = try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                subscriptionInfo.mccString
            } else {
                subscriptionInfo.mcc.takeIf { it in 0..999 }?.toString()
            }
        } catch (exception: Exception) {
            null
        }
        val mobileNetworkCode = try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                subscriptionInfo.mncString
            } else {
                subscriptionInfo.mnc.takeIf { it in 0..999 }?.toString()
            }
        } catch (exception: Exception) {
            null
        }
        val carrierName = try {
            subscriptionInfo.carrierName?.toString()?.takeIf { it.isNotBlank() }
        } catch (exception: Exception) {
            null
        }
        val displayName = try {
            subscriptionInfo.displayName?.toString()?.takeIf { it.isNotBlank() }
        } catch (exception: Exception) {
            null
        }
        val countryIso = try {
            subscriptionInfo.countryIso
        } catch (exception: Exception) {
            null
        }
        val isRoaming = try {
            subscriptionManager?.isNetworkRoaming(subscriptionId)
        } catch (exception: Exception) {
            null
        }
        val signalStrengthLevel = try {
            signalStrength?.level
        } catch (exception: Exception) {
            null
        }

        // Token strings come from the SIM state, data state, and network type
        // getters; Dart maps them to localized text in lib/ui/localized_values.dart.
        return linkedMapOf(
            "subscriptionId" to subscriptionId,
            "slotIndex" to slotIndex,
            "isEmbedded" to isEmbedded,
            "carrierName" to carrierName,
            "displayName" to displayName,
            "mobileCountryCode" to mobileCountryCode,
            "mobileNetworkCode" to mobileNetworkCode,
            "countryIso" to countryIso,
            "roaming" to isRoaming,
            "isDefaultDataSubscription" to (subscriptionId == defaultDataSubscriptionId),
            "simState" to readSimStateToken(simState),
            "dataNetworkType" to readNetworkTypeName(dataNetworkType),
            "voiceNetworkType" to readNetworkTypeName(voiceNetworkType),
            "dataState" to readDataStateToken(dataState),
            "signalStrengthLevel" to signalStrengthLevel,
            "signalStrengthDbm" to signalStrengthDbm,
            "signalStrengths" to signalStrengths,
        )
    }

    /**
     * One entry per radio technology in [SignalStrength] (for example separate
     * LTE and 5G NR values), available from Android 10 (API 29).
     */
    private fun readCellSignalStrengths(
        signalStrength: SignalStrength?,
    ): List<Map<String, Any?>> {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q || signalStrength == null) {
            return emptyList()
        }
        return try {
            signalStrength.cellSignalStrengths.map { cellSignal ->
                mapOf(
                    "networkType" to readCellSignalTypeName(cellSignal),
                    "dbm" to cellSignal.dbm.takeIf { it < 0 },
                    "level" to cellSignal.level,
                )
            }
        } catch (exception: Exception) {
            emptyList()
        }
    }

    private fun readCellSignalTypeName(cellSignal: CellSignalStrength): String? {
        return when {
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q &&
                cellSignal is CellSignalStrengthNr -> "5G NR"
            cellSignal is CellSignalStrengthLte -> "LTE"
            cellSignal is CellSignalStrengthWcdma -> "WCDMA"
            cellSignal is CellSignalStrengthGsm -> "GSM"
            cellSignal is CellSignalStrengthCdma -> "CDMA"
            Build.VERSION.SDK_INT >= Build.VERSION_CODES.P &&
                cellSignal is CellSignalStrengthTdscdma -> "TD-SCDMA"
            else -> null
        }
    }

    private fun readSimStateToken(simState: Int?): String? {
        return when (simState) {
            TelephonyManager.SIM_STATE_ABSENT -> "ABSENT"
            TelephonyManager.SIM_STATE_PIN_REQUIRED -> "PIN_REQUIRED"
            TelephonyManager.SIM_STATE_PUK_REQUIRED -> "PUK_REQUIRED"
            TelephonyManager.SIM_STATE_NETWORK_LOCKED -> "NETWORK_LOCKED"
            TelephonyManager.SIM_STATE_READY -> "READY"
            TelephonyManager.SIM_STATE_NOT_READY -> "NOT_READY"
            TelephonyManager.SIM_STATE_PERM_DISABLED -> "PERM_DISABLED"
            TelephonyManager.SIM_STATE_CARD_IO_ERROR -> "CARD_IO_ERROR"
            TelephonyManager.SIM_STATE_CARD_RESTRICTED -> "CARD_RESTRICTED"
            TelephonyManager.SIM_STATE_UNKNOWN -> "UNKNOWN"
            null -> null
            else -> null
        }
    }

    private fun readDataStateToken(dataState: Int?): String? {
        return when (dataState) {
            TelephonyManager.DATA_DISCONNECTED -> "DISCONNECTED"
            TelephonyManager.DATA_CONNECTING -> "CONNECTING"
            TelephonyManager.DATA_CONNECTED -> "CONNECTED"
            TelephonyManager.DATA_SUSPENDED -> "SUSPENDED"
            TelephonyManager.DATA_DISCONNECTING -> "DISCONNECTING"
            TelephonyManager.DATA_HANDOVER_IN_PROGRESS -> "HANDOVER_IN_PROGRESS"
            null -> null
            else -> "UNKNOWN"
        }
    }

    private fun readNetworkTypeName(networkType: Int?): String? {
        return when (networkType) {
            TelephonyManager.NETWORK_TYPE_NR -> "5G NR"
            TelephonyManager.NETWORK_TYPE_LTE -> "LTE"
            TelephonyManager.NETWORK_TYPE_HSPAP -> "HSPA+"
            TelephonyManager.NETWORK_TYPE_HSPA -> "HSPA"
            TelephonyManager.NETWORK_TYPE_HSDPA -> "HSDPA"
            TelephonyManager.NETWORK_TYPE_HSUPA -> "HSUPA"
            TelephonyManager.NETWORK_TYPE_UMTS -> "UMTS"
            TelephonyManager.NETWORK_TYPE_TD_SCDMA -> "TD-SCDMA"
            TelephonyManager.NETWORK_TYPE_EVDO_B -> "EVDO B"
            TelephonyManager.NETWORK_TYPE_EVDO_A -> "EVDO A"
            TelephonyManager.NETWORK_TYPE_EVDO_0 -> "EVDO 0"
            TelephonyManager.NETWORK_TYPE_EHRPD -> "eHRPD"
            TelephonyManager.NETWORK_TYPE_IWLAN -> "IWLAN"
            TelephonyManager.NETWORK_TYPE_CDMA -> "CDMA"
            TelephonyManager.NETWORK_TYPE_EDGE -> "EDGE"
            TelephonyManager.NETWORK_TYPE_GPRS -> "GPRS"
            TelephonyManager.NETWORK_TYPE_GSM -> "GSM"
            TelephonyManager.NETWORK_TYPE_IDEN -> "iDEN"
            TelephonyManager.NETWORK_TYPE_1xRTT -> "1xRTT"
            TelephonyManager.NETWORK_TYPE_UNKNOWN -> null
            null -> null
            else -> null
        }
    }
}
