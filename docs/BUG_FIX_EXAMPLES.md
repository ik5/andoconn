# Four native bug-fix examples

During the code review pass, four bugs were found in the Kotlin Android code
under `android/app/src/main/kotlin/com/linesip/andoconn/`. All four are fixed in
the repository. This document records each bug as a small case study: what the
user would notice, why it happened, what changed, and how to verify the fix.

These bugs are all in native Android code, so `flutter test` (which runs Dart)
does not execute them. Verification here is by code reading plus the manual
checks in [TESTING.md](TESTING.md#manual-device-test-checklist).

---

## Bug 1: Wi-Fi details could come from the wrong network on Android 12+

**File:** `ConnectivitySnapshotReader.kt` — `readActiveWifiInfo()`

**Symptom:** On Android 12 and newer, the Wi-Fi card could show the SSID,
signal, or frequency of a network that is not the phone's active connection.
This is easiest to notice with a VPN active, or on devices where more than one
network is registered with Android: the card might show Wi-Fi data while the
active/default network is actually cellular or a VPN, or show a different
network's details.

**Cause:** Android 12 deprecated `WifiManager.connectionInfo`. The replacement
is to ask `ConnectivityManager` for the capabilities of the *active* network
and read `transportInfo` as `WifiInfo`. The original code iterated
`connectivityManager.allNetworks` and took the Wi-Fi info from the first network
that happened to expose it:

```kotlin
// Before (conceptual): could pick an inactive/other network
val wifiInfo = connectivityManager.allNetworks
    .firstNotNullOfOrNull { network ->
        connectivityManager.getNetworkCapabilities(network)
            ?.transportInfo as? WifiInfo
    }
```

`allNetworks` lists every network Android currently knows about, not just the
one carrying traffic. The first match is not guaranteed to be the active one.

**Fix:** Read only `connectivityManager.activeNetwork`, and fall back to
`wifiManager.connectionInfo` only when the active network's transport info is
not a `WifiInfo` (older Android, or some VPN setups):

```kotlin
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
```

**Why this is right:** The app only wants the current connection. There is no
reason to inspect other networks, and doing so is also closer to the read-only,
minimal-data goal. `connectionInfo` remains a fallback so older devices still
show Wi-Fi details.

**How to verify:** On Android 12+, connect to Wi-Fi, compare the card with
Android's Wi-Fi screen, then activate a VPN (if available) and refresh. See the
Wi-Fi checks in [TESTING.md](TESTING.md#wifi-and-bug-fix-check-1).

---

## Bug 2: 5925 MHz was classified as both 5 GHz and 6 GHz

**File:** `ConnectivitySnapshotReader.kt` — `readWirelessBand()`

**Symptom:** A 6 GHz Wi-Fi connection (channel 1 at 5925 MHz, the first 6 GHz
channel) could be labelled **5 GHz** instead of **6 GHz**.

**Cause:** The ranges overlapped at the boundary 5925 MHz:

```kotlin
// Before
private fun readWirelessBand(frequencyMhz: Int): String? {
    return when (frequencyMhz) {
        in 2400..2500 -> "BAND_2_4_GHZ"
        in 4900..5925 -> "BAND_5_GHZ"
        in 5925..7125 -> "BAND_6_GHZ"
        in 57000..71000 -> "BAND_60_GHZ"
        else -> null
    }
}
```

Kotlin `when` checks branches in order. Because `4900..5925` came first and
included 5925, the 6 GHz branch was unreachable for 5925 MHz. The result was
still a valid token, so the UI silently showed the wrong band instead of an
error.

**Fix:** Make the 5 GHz range end just before 5925 MHz:

```kotlin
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
```

**Why this is right:** `until 5925` describes the half-open interval
`[4900, 5925)`, so the two ranges no longer overlap and 5925 MHz has exactly one
classification (6 GHz). Neighbouring functions such as `readWirelessChannel`
use frequency values without this overlap.

**How to verify:** Read `readWirelessBand` in the file above; on a 6 GHz-capable
router/phone confirm the Wi-Fi card shows **6 GHz** when connected to the 6 GHz
SSID, and **5 GHz** on a 5 GHz SSID. See the band check in
[TESTING.md](TESTING.md#wifi-band-and-bug-fix-check-2).

---

## Bug 3: GNSS satellite counts stayed stale after permission loss or pause

**File:** `LocationSnapshotReader.kt` — GNSS callback registration/clearing

**Symptom:** After satellite counts had been received, pressing Home (pausing
the app) or revoking location permission could leave the old satellite count,
used-in-fix count, and constellation breakdown in place. On returning, or even
in the same snapshot after permission was gone, the Location card could show
numbers from before instead of **Not available**.

**Cause:** GNSS updates arrive through a callback and the results are cached in
three fields. `unregisterGnssCallback()` stopped the callback and reset the
registration flags, but did not clear the cached counts:

```kotlin
// Before: callback stopped, cached values kept
private fun unregisterGnssCallback() {
    val callback = gnssCallback
    if (callback != null) {
        try {
            locationManager?.unregisterGnssStatusCallback(callback)
        } catch (exception: Exception) {
            // ignored
        }
    }
    gnssCallback = null
    isGnssCallbackRegistered = false
}
```

When permission was later missing, `readSnapshot()` returned the cached
`gnssSatelliteCount` values anyway. Also, the callback registration caught only
one narrow exception type, while vendor implementations can throw other runtime
exceptions during registration.

**Fix:** Add `clearGnssStatus()`, call it from `unregisterGnssCallback()` on
every path (permission loss, pause, and setup), and catch broad exceptions
around registration and unregistration:

```kotlin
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

private fun clearGnssStatus() {
    gnssSatelliteCount = null
    gnssUsedInFixCount = null
    gnssConstellationCounts.clear()
}
```

Because `gnssSatelliteCount` becomes `null`, `readSnapshot()` emits
`"gnss" to null`, and the Dart model/UI show **Not available** for the
satellite rows.

**Why this is right:** Cached sensor data must never outlive the permission or
foreground period that allowed it to be read. Clearing at the single point
where the callback is unregistered covers pause, permission revocation, and
failed registration without duplicating code in each caller. Catching
`Exception` (rather than assuming only one framework exception) matches the
defensive style used in the other readers so a vendor-specific failure cannot
crash the snapshot.

**How to verify:** Follow the Location & GPS checks in
[TESTING.md](TESTING.md#location--gps-and-bug-fix-check-3), especially: get
GNSS counts outdoors, revoke location permission, reopen, and confirm the
counts disappear.

---

## Bug 4: Telephony default-subscription lookup could abort a section

**Files:**
`CellularSnapshotReader.kt` — `readSnapshot()`
`ConnectivitySnapshotReader.kt` — `readOverview()`

**Symptom:** On some phones or OS builds, the Cellular card (or the Overview
card's default data subscription) could be empty or show all fields
unavailable even when permissions were granted. In practice, section wrappers
could catch the failure in some paths, but a failed default-subscription call
would either drop the whole cellular snapshot (including SIMs that could have
been read) or lose the Overview default subscription value.

**Cause:** Both places called
`SubscriptionManager.getDefaultDataSubscriptionId()` and caught only
`SecurityException`:

```kotlin
// Before (both files)
val defaultDataSubscriptionId = try {
    SubscriptionManager.getDefaultDataSubscriptionId()
        .takeIf { it != SubscriptionManager.INVALID_SUBSCRIPTION_ID }
} catch (exception: SecurityException) {
    null
}
```

`getDefaultDataSubscriptionId()` is a static-ish framework call whose
implementation varies by Android version and vendor. It can throw other
runtime exceptions (for example `IllegalArgumentException`,
`NullPointerException`, or `UnsupportedOperationException` on unusual
multi-SIM/embedded setups). Those were not caught, so the `cellular` reader
aborted before reading the SIMs, returning an empty map, and the overview
reader aborted its remaining work.

**Fix:** Catch `Exception` at both call sites:

```kotlin
// After (both files)
val defaultDataSubscriptionId = try {
    SubscriptionManager.getDefaultDataSubscriptionId()
        .takeIf { it != SubscriptionManager.INVALID_SUBSCRIPTION_ID }
} catch (exception: Exception) {
    null
}
```

**Why this is right:** The default subscription ID is optional metadata. If
Android cannot provide it, the rest of the section is still useful, and the
reader already represents "unknown" as `null`. Using the same broad catch as
the surrounding defensive reads keeps the section-isolation design consistent:
one broken optional getter cannot erase unrelated SIM/cellular data.

**How to verify:** On a device with a SIM, replace the catch mentally (or in a
temporary local build) and confirm code paths compile and the section still
renders when the ID is null. On-device, the Cellular and Overview checks in
[TESTING.md](TESTING.md#cellular--sim-and-bug-fix-check-4) exercise this code;
on devices where the call throws, SIM details will now appear without the
default marker rather than the card going blank.
