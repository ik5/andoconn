#!/usr/bin/env bash
#
# Prepare and run AndoConn on an Android emulator for one supported API level.
#
# Typical use:
#   ./scripts/emulator.sh 31
#
# That single command:
#   1. locates the Android SDK (ANDROID_HOME, ANDROID_SDK_ROOT, or ~/Android/Sdk);
#   2. installs the matching Google APIs x86_64 system image if it is missing;
#   3. creates the AVD `andoconn_api<api>` if it is missing;
#   4. starts the emulator (or reuses it if already running) and waits for boot;
#   5. runs `flutter run -d <emulator serial>` so the debug app is built,
#      installed, launched, and attached to logs.
#
# The emulator stays running after `flutter run` exits. Stop it with:
#   ./scripts/emulator.sh --stop 31
#
# Other commands:
#   ./scripts/emulator.sh --list     show supported API levels
#   ./scripts/emulator.sh --help     show this help
#
# Environment variables:
#   ANDROID_HOME / ANDROID_SDK_ROOT   Android SDK location (default: ~/Android/Sdk)
#   ANDOCONN_EMULATOR_MEMORY          AVD RAM in MB (default: 2048)
#   ANDOCONN_EMULATOR_CORES           AVD CPU cores (default: 2)
#
# Running two emulators at once is possible but uses a lot of RAM; prefer one.

set -euo pipefail

supported_api_levels="24 30 31 36"
android_sdk_directory=""
avd_name=""
emulator_serial=""

script_directory="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repository_directory="$(cd "${script_directory}/.." && pwd)"

log_message() {
    printf '[emulator] %s\n' "$*"
}

fail() {
    printf '[emulator] error: %s\n' "$*" >&2
    exit 1
}

android_version_label() {
    case "$1" in
        24) printf 'Android 7.0\n' ;;
        30) printf 'Android 11\n' ;;
        31) printf 'Android 12\n' ;;
        36) printf 'Android 16\n' ;;
        *) printf 'Android API %s\n' "$1" ;;
    esac
}

avd_name_for_api() {
    printf 'andoconn_api%s\n' "$1"
}

usage() {
    # Print the comment block at the top of this file without the shebang and
    # the leading "# " on each line.
    awk '
        NR <= 2 { next }
        /^#/ { sub(/^# ?/, ""); print; next }
        { exit }
    ' "${BASH_SOURCE[0]}"
}

validate_api_level() {
    local candidate_api_level="$1"
    local supported_api_level
    for supported_api_level in ${supported_api_levels}; do
        if [[ "${candidate_api_level}" == "${supported_api_level}" ]]; then
            return 0
        fi
    done
    return 1
}

require_command() {
    local command_name="$1"
    local installation_hint="$2"
    if ! command -v "${command_name}" >/dev/null 2>&1; then
        fail "'${command_name}' was not found. ${installation_hint}"
    fi
}

configure_android_environment() {
    if [[ -n "${ANDROID_HOME:-}" && -d "${ANDROID_HOME}" ]]; then
        android_sdk_directory="${ANDROID_HOME}"
    elif [[ -n "${ANDROID_SDK_ROOT:-}" && -d "${ANDROID_SDK_ROOT}" ]]; then
        android_sdk_directory="${ANDROID_SDK_ROOT}"
    elif [[ -d "${HOME}/Android/Sdk" ]]; then
        android_sdk_directory="${HOME}/Android/Sdk"
    else
        fail "Android SDK not found. Set ANDROID_HOME to your Android SDK directory."
    fi

    android_sdk_directory="$(cd "${android_sdk_directory}" && pwd)"
    export ANDROID_HOME="${android_sdk_directory}"
    export ANDROID_SDK_ROOT="${android_sdk_directory}"

    local tool_directory
    for tool_directory in \
        "${android_sdk_directory}/cmdline-tools/latest/bin" \
        "${android_sdk_directory}/emulator" \
        "${android_sdk_directory}/platform-tools"; do
        if [[ -d "${tool_directory}" ]]; then
            PATH="${tool_directory}:${PATH}"
        fi
    done
    export PATH

    if [[ "$(uname -s)" == "Linux" && ! -e /dev/kvm ]]; then
        log_message "Warning: /dev/kvm is missing; the emulator may be very slow or fail to start."
    fi
}

list_api_levels() {
    printf 'Supported Android API levels:\n'
    local android_api_level
    for android_api_level in ${supported_api_levels}; do
        printf '  %-2s  %-12s  AVD: %s\n' \
            "${android_api_level}" \
            "$(android_version_label "${android_api_level}")" \
            "$(avd_name_for_api "${android_api_level}")"
    done
}

ensure_system_image() {
    local android_api_level="$1"
    local system_image_package="system-images;android-${android_api_level};google_apis;x86_64"
    local system_image_directory="${android_sdk_directory}/system-images/android-${android_api_level}/google_apis/x86_64"

    if [[ -d "${system_image_directory}" ]]; then
        return 0
    fi

    require_command "sdkmanager" \
        "Install Android command-line tools or run sdkmanager manually."
    log_message "System image for API ${android_api_level} is not installed."
    log_message "Installing ${system_image_package} (downloads several GB; needs internet)."
    sdkmanager "${system_image_package}"
    if [[ ! -d "${system_image_directory}" ]]; then
        fail "sdkmanager finished but ${system_image_directory} is missing."
    fi
}

avd_exists() {
    if emulator -list-avds 2>/dev/null | grep -Fxq "${avd_name}"; then
        return 0
    fi
    return 1
}

ensure_avd() {
    local android_api_level="$1"
    local system_image_package="system-images;android-${android_api_level};google_apis;x86_64"

    if avd_exists; then
        return 0
    fi

    require_command "avdmanager" \
        "Install Android command-line tools or create the AVD in Android Studio."
    local device_profile="pixel_5"
    if ! avdmanager list device 2>/dev/null | grep -q '"pixel_5"'; then
        device_profile="pixel"
    fi

    log_message "Creating AVD ${avd_name} (${device_profile}, API ${android_api_level})..."
    # avdmanager asks whether to create a custom hardware profile; answer no.
    printf 'no\n' | avdmanager create avd \
        --name "${avd_name}" \
        --package "${system_image_package}" \
        --device "${device_profile}"

    if ! avd_exists; then
        fail "AVD creation did not produce ${avd_name}."
    fi
}

find_running_emulator_serial() {
    local candidate_serial
    local candidate_avd_name

    while IFS= read -r candidate_serial; do
        [[ -z "${candidate_serial}" ]] && continue
        candidate_avd_name="$(
            adb -s "${candidate_serial}" emu avd name 2>/dev/null \
                | head -n 1 \
                | tr -d '\r' \
                || true
        )"
        if [[ "${candidate_avd_name}" == "${avd_name}" ]]; then
            printf '%s\n' "${candidate_serial}"
            return 0
        fi
    done < <(adb devices 2>/dev/null | awk 'NR > 1 && $2 == "device" { print $1 }')
    return 1
}

wait_for_emulator_serial() {
    local start_time=$SECONDS
    local last_report_time=$SECONDS

    emulator_serial="$(find_running_emulator_serial || true)"
    while [[ -z "${emulator_serial}" ]]; do
        if (( SECONDS - start_time >= 240 )); then
            return 1
        fi
        if (( SECONDS - last_report_time >= 10 )); then
            log_message "Waiting for ${avd_name} to appear in adb... ($((SECONDS - start_time))s)"
            last_report_time=$SECONDS
        fi
        sleep 2
        emulator_serial="$(find_running_emulator_serial || true)"
    done
    return 0
}

wait_for_boot() {
    local start_time=$SECONDS
    local last_report_time=$SECONDS

    while true; do
        local boot_completed
        boot_completed="$(
            adb -s "${emulator_serial}" shell getprop sys.boot_completed 2>/dev/null \
                | tr -d '\r\n' \
                || true
        )"
        if [[ "${boot_completed}" == "1" ]]; then
            adb -s "${emulator_serial}" shell wm dismiss-keyguard >/dev/null 2>&1 || true
            return 0
        fi

        if (( SECONDS - start_time >= 300 )); then
            return 1
        fi
        if (( SECONDS - last_report_time >= 10 )); then
            log_message "Waiting for ${emulator_serial} to finish booting... ($((SECONDS - start_time))s)"
            last_report_time=$SECONDS
        fi
        sleep 2
    done
}

start_emulator_if_needed() {
    if emulator_serial="$(find_running_emulator_serial)"; then
        log_message "Reusing running AVD ${avd_name} as ${emulator_serial}."
        return 0
    fi

    if adb devices 2>/dev/null \
        | awk 'NR > 1 && $1 ~ /^emulator-/ { found = 1 } END { exit(found ? 0 : 1) }'; then
        log_message "Another emulator is already running; memory may be tight."
    fi

    local emulator_log_directory="${TMPDIR:-/tmp}/andoconn-emulator"
    local emulator_log_file="${emulator_log_directory}/${avd_name}.log"
    local emulator_memory="${ANDOCONN_EMULATOR_MEMORY:-2048}"
    local emulator_cores="${ANDOCONN_EMULATOR_CORES:-2}"
    mkdir -p "${emulator_log_directory}"

    log_message "Starting ${avd_name} (${emulator_memory} MB RAM, ${emulator_cores} cores)."
    log_message "Emulator log: ${emulator_log_file}"
    nohup emulator \
        -avd "${avd_name}" \
        -memory "${emulator_memory}" \
        -cores "${emulator_cores}" \
        -no-boot-anim \
        >"${emulator_log_file}" 2>&1 &
    local emulator_process_id=$!

    if ! wait_for_emulator_serial; then
        if ! kill -0 "${emulator_process_id}" 2>/dev/null; then
            log_message "Emulator process exited; last log lines:"
            tail -n 20 "${emulator_log_file}" >&2 || true
            fail "Could not start ${avd_name}. See ${emulator_log_file}."
        fi
        tail -n 20 "${emulator_log_file}" >&2 || true
        fail "Timed out waiting for ${avd_name} to appear in adb. See ${emulator_log_file}."
    fi
}

stop_emulator() {
    require_command "adb" "Install Android platform-tools."
    if ! emulator_serial="$(find_running_emulator_serial)"; then
        log_message "No running emulator found for ${avd_name}."
        return 0
    fi

    log_message "Stopping ${avd_name} (${emulator_serial})..."
    adb -s "${emulator_serial}" emu kill >/dev/null 2>&1 || true

    local start_time=$SECONDS
    while find_running_emulator_serial >/dev/null 2>&1; do
        if (( SECONDS - start_time >= 30 )); then
            fail "Emulator ${emulator_serial} did not stop within 30 seconds."
        fi
        sleep 1
    done
    log_message "Stopped ${avd_name}."
}

run_emulator() {
    local android_api_level="$1"

    configure_android_environment
    require_command "adb" "Install Android platform-tools."
    require_command "emulator" "Install the Android emulator with: sdkmanager emulator"
    require_command "flutter" "Install Flutter and make sure it is on PATH."

    avd_name="$(avd_name_for_api "${android_api_level}")"
    ensure_system_image "${android_api_level}"
    ensure_avd "${android_api_level}"
    start_emulator_if_needed

    if ! wait_for_boot; then
        fail "Timed out waiting for ${emulator_serial} to finish booting."
    fi

    log_message "${avd_name} is ready as ${emulator_serial}."
    log_message "Starting flutter run (press q or Ctrl-C to quit; the emulator stays running)."
    cd "${repository_directory}"
    exec flutter run -d "${emulator_serial}"
}

main() {
    if [[ $# -eq 0 ]]; then
        usage >&2
        exit 1
    fi

    case "$1" in
        -h | --help)
            usage
            exit 0
            ;;
        --list)
            list_api_levels
            exit 0
            ;;
        --stop)
            if [[ $# -ne 2 ]]; then
                usage >&2
                exit 1
            fi
            if ! validate_api_level "$2"; then
                printf '[emulator] error: unsupported API level "%s". Supported: %s\n' \
                    "$2" "${supported_api_levels}" >&2
                exit 1
            fi
            avd_name="$(avd_name_for_api "$2")"
            configure_android_environment
            stop_emulator
            exit 0
            ;;
        -*)
            usage >&2
            exit 1
            ;;
        *)
            if [[ $# -ne 1 ]]; then
                usage >&2
                exit 1
            fi
            if ! validate_api_level "$1"; then
                printf '[emulator] error: unsupported API level "%s". Supported: %s\n' \
                    "$1" "${supported_api_levels}" >&2
                exit 1
            fi
            run_emulator "$1"
            ;;
    esac
}

main "$@"
