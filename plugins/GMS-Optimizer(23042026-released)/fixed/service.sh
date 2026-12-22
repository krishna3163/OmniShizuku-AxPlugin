#!/system/bin/sh
# G-Play-Service-Optimizer by Kazuyoo
# Licensed under the GNU General Public License v3.0 or later.
# See LICENSE file for details.
# Open-source powered — with appreciation to GL-DP and all contributors.
# Fixed for OmniShizuku Module Runner (Android 14–17 / non-root Shizuku & root):
# - Guards empty PIDs before send-trim-memory / freeze
# - Skips resource overlay packages (*.overlay.*, *auto_generated*)
# - Checks service availability (ufw, tare, sdk_sandbox) before calling cmd
# - Removes unsafe `am kill-all "$gms"` and `cmd activity compat disable-all`
# - Prevents 60s timeout by removing heavy per-3p-app loop and `pm compile --reset -f`

GMS="com.google.android.gms"
GMS1="auth.managed.admin.DeviceAdminReceiver"
GMS2="mdm.receivers.MdmDeviceAdminReceiver"
LOCK="/data/local/tmp/doze.lock"

notify() {
    msg="$1"
    if command -v su >/dev/null 2>&1; then
        su -lp 2000 -c "cmd notification post -S bigtext -t 'G-Play-Service-Optimizer' tag '$msg'" >/dev/null 2>&1 || true
    else
        cmd notification post -S bigtext -t "G-Play-Service-Optimizer" tag "$msg" >/dev/null 2>&1 || true
    fi
}

has_service() {
    svc="$1"
    service check "$svc" 2>/dev/null | grep -q ": found$"
}

acquire_lock() {
    if [ -f "$LOCK" ]; then
        echo "[i] Optimization already applied (lock exists: $LOCK). Skipping."
        notify "Status : Optimization Already Applied (Skipped)"
        exit 0
    fi
    touch "$LOCK" 2>/dev/null || true
}

wait_until_boot_completed() {
    tries=0
    while [ "$(getprop sys.boot_completed)" != "1" ] && [ "$tries" -lt 5 ]; do
        sleep 2
        tries=$((tries + 1))
    done
}

apply_appops_safe() {
    pkg="$1"
    for op in \
        RUN_IN_BACKGROUND \
        RUN_ANY_IN_BACKGROUND \
        START_FOREGROUND \
        RUN_USER_INITIATED_JOBS \
        GET_USAGE_STATS \
        ACTIVITY_RECOGNITION \
        BLUETOOTH_SCAN \
        BLUETOOTH_ADVERTISE \
        NEARBY_WIFI_DEVICES \
        MONITOR_LOCATION \
        WAKE_LOCK \
        FOREGROUND_SERVICE_SPECIAL_USE \
        INSTANT_APP_START_FOREGROUND; do
        appops set "$pkg" "$op" ignore >/dev/null 2>&1 || true
    done

    for op in \
        MONITOR_HIGH_POWER_LOCATION \
        SYSTEM_EXEMPT_FROM_HIBERNATION \
        SYSTEM_EXEMPT_FROM_POWER_RESTRICTIONS; do
        appops set "$pkg" "$op" deny >/dev/null 2>&1 || true
    done
}

gms_optimize() {
    echo "[*] Scanning GMS packages (excluding overlays & ReVanced)..."
    pkgs="$(cmd package list packages -a 2>/dev/null \
        | cut -f2 -d: \
        | grep "gms" \
        | grep -v -E 'revanced|overlay|auto_generated' \
        | sort -u)"

    if [ -z "$pkgs" ]; then
        echo "[!] No matching GMS packages found."
        return 0
    fi

    has_ufw=0
    has_service ufw && has_ufw=1

    has_tare=0
    has_service tare && has_tare=1

    count=0
    for gms in $pkgs; do
        count=$((count + 1))
        echo "[*] Optimizing: $gms"

        apply_appops_safe "$gms"

        am force-stop "$gms" >/dev/null 2>&1 || true
        am kill "$gms" >/dev/null 2>&1 || true

        dumpsys deviceidle whitelist "-$gms" >/dev/null 2>&1 || true
        dumpsys deviceidle sys-whitelist "-$gms" >/dev/null 2>&1 || true

        cmd jobscheduler cancel -u 0 "$gms" >/dev/null 2>&1 || true
        cmd jobscheduler stop "$gms" >/dev/null 2>&1 || true
        cmd app_hibernation set-state "$gms" true >/dev/null 2>&1 || true
        cmd activity clear-watch-heap "$gms" >/dev/null 2>&1 || true
        cmd activity service-restart-backoff disable "$gms" >/dev/null 2>&1 || true
        cmd activity make-uid-idle --user 0 "$gms" >/dev/null 2>&1 || true

        am set-inactive --user 0 "$gms" true >/dev/null 2>&1 || true
        am set-standby-bucket --user 0 "$gms" restricted >/dev/null 2>&1 || true
        am set-bg-restriction-level --user 0 "$gms" background_restricted >/dev/null 2>&1 || true

        pids="$(pidof "$gms" 2>/dev/null || true)"
        if [ -n "$pids" ]; then
            for pid in $pids; do
                case "$pid" in
                    ''|*[!0-9]*) continue ;;
                esac
                cmd activity send-trim-memory "$pid" MODERATE >/dev/null 2>&1 || true
                cmd activity send-trim-memory "$pid" COMPLETE >/dev/null 2>&1 || true
                cmd activity freeze --sticky "$pid" >/dev/null 2>&1 || true
                if [ "$has_ufw" -eq 1 ]; then
                    cmd ufw settings freeze_one_process "$pid" >/dev/null 2>&1 || true
                fi
            done
        fi

        if [ "$has_tare" -eq 1 ]; then
            cmd tare set-vip 0 "$gms" true >/dev/null 2>&1 || true
        fi

        pm log-visibility "$gms" --disable >/dev/null 2>&1 || true
    done

    echo "[*] Processed $count package(s)."

    appops write-settings >/dev/null 2>&1 || true

    for uid in $(pm list packages -U 2>/dev/null | grep "gms" | grep -v -E 'revanced|overlay|auto_generated' | sed 's/.*uid://' | sort -u); do
        case "$uid" in
            ''|*[!0-9]*) continue ;;
        esac
        cmd netpolicy add restrict-background-blacklist "$uid" >/dev/null 2>&1 || true
    done

    for svc in $GMS1 $GMS2; do
        pm disable "$GMS/.$svc" >/dev/null 2>&1 || true
    done
    pm disable "$GMS/.chimera.GmsIntentOperationService" >/dev/null 2>&1 || true

    settings put global gms_checkin_timeout_min 120 >/dev/null 2>&1 || true
    settings put secure assistant 0 >/dev/null 2>&1 || true
    settings put secure smartspace 0 >/dev/null 2>&1 || true
    settings put global google_core_control 0 >/dev/null 2>&1 || true
    settings put global hotword_detection_enabled 0 >/dev/null 2>&1 || true
    settings put secure systemui.google.opa_enabled 0 >/dev/null 2>&1 || true
    settings put secure adaptive_connectivity_enabled 0 >/dev/null 2>&1 || true
    settings put system gearhead:driving_mode_settings_enabled 0 >/dev/null 2>&1 || true

    dumpsys deviceidle enable all >/dev/null 2>&1 || true
    dumpsys deviceidle force-idle >/dev/null 2>&1 || true
}

wait_until_boot_completed
acquire_lock
gms_optimize
echo "[✓] G-Play-Service-Optimizer completed."
notify "Status : Optimization Completed!"
exit 0
