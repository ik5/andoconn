#!/usr/bin/env bash
# Capture an Android screenshot through adb and save it as a PNG.
#
# Usage:
#   scripts/capture-screenshot.sh [--device SERIAL] <name-or-path>
#
# Examples:
#   scripts/capture-screenshot.sh dashboard-light
#   scripts/capture-screenshot.sh docs/images/dashboard-dark.png
#   scripts/capture-screenshot.sh --device emulator-5554 dashboard
#
# A bare file name (or a relative path without a directory) is saved under
# docs/images/. Explicit paths are used unchanged. Missing parent directories
# are created, and .png is appended when the name has no .png extension.

set -euo pipefail

default_directory="docs/images"
device_serial=""

usage() {
    cat <<'USAGE'
Usage: scripts/capture-screenshot.sh [--device SERIAL] <name-or-path>

Captures the current Android screen with `adb exec-out screencap -p` and writes
it as a PNG.

  --device SERIAL   Use this device when more than one is connected.
  -h, --help        Show this help.

A bare name such as `dashboard` is saved as docs/images/dashboard.png.
A path such as `docs/images/dashboard.png` is used as given.
USAGE
}

while (( $# > 0 )); do
    case "$1" in
        -d|--device)
            if [[ $# -lt 2 ]]; then
                echo "error: $1 needs a device serial" >&2
                exit 2
            fi
            device_serial="$2"
            shift 2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        --)
            shift
            break
            ;;
        -*)
            echo "error: unknown option: $1" >&2
            usage >&2
            exit 2
            ;;
        *)
            break
            ;;
    esac
done

if (( $# != 1 )); then
    usage >&2
    exit 2
fi

target="$1"
if [[ "$target" != *.png && "$target" != *.PNG ]]; then
    target="$target.png"
fi
case "$target" in
    */*) output_path="$target" ;;
    *) output_path="$default_directory/$target" ;;
esac

if ! command -v adb >/dev/null 2>&1; then
    echo "error: adb was not found in PATH" >&2
    exit 1
fi

if [[ -z "$device_serial" ]]; then
    device_serials=()
    while IFS= read -r serial; do
        device_serials+=("$serial")
    done < <(adb devices | awk 'NR > 1 && $2 ~ /^(device|unauthorized|offline)$/ { print $1 }')

    if (( ${#device_serials[@]} == 0 )); then
        echo "error: no Android device found." >&2
        echo "Connect a phone or start an emulator, then check 'adb devices'." >&2
        echo "If a device is listed as unauthorized, unlock it and allow USB debugging." >&2
        exit 1
    fi
    if (( ${#device_serials[@]} > 1 )); then
        echo "error: more than one device; choose one with --device:" >&2
        printf '  %s\n' "${device_serials[@]}" >&2
        exit 1
    fi
    device_serial="${device_serials[0]}"
fi

device_state="$(adb -s "$device_serial" get-state 2>/dev/null || true)"
case "$device_state" in
    device) ;;
    unauthorized)
        echo "error: device $device_serial is unauthorized." >&2
        echo "Unlock the phone and allow the USB debugging prompt." >&2
        exit 1
        ;;
    offline)
        echo "error: device $device_serial is offline. Reconnect it or restart adb." >&2
        exit 1
        ;;
    *)
        echo "error: device $device_serial is not available (state: ${device_state:-unknown})." >&2
        exit 1
        ;;
esac

mkdir -p "$(dirname "$output_path")"
temporary_path="${output_path}.partial"
if ! adb -s "$device_serial" exec-out screencap -p > "$temporary_path"; then
    rm -f "$temporary_path"
    echo "error: screenshot capture failed" >&2
    exit 1
fi

if [[ ! -s "$temporary_path" ]]; then
    rm -f "$temporary_path"
    echo "error: adb returned an empty screenshot" >&2
    exit 1
fi

png_signature="$(od -An -tx1 -N8 "$temporary_path" | tr -d ' \n')"
if [[ "$png_signature" != "89504e470d0a1a0a" ]]; then
    rm -f "$temporary_path"
    echo "error: adb returned data that is not a PNG" >&2
    exit 1
fi

mv "$temporary_path" "$output_path"
echo "Saved screenshot to $output_path"
