#!/system/bin/sh
TARGET="com.garena.game.codm"

settings delete global angle_gl_driver_selection_pkgs 2>/dev/null
settings delete global angle_gl_driver_selection_values 2>/dev/null
settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings put global wifi_power_save 1 2>/dev/null

settings put secure long_press_timeout 400 2>/dev/null
settings put secure multi_press_timeout 300 2>/dev/null
settings delete secure tap_duration_threshold 2>/dev/null
settings delete secure touch_blocking_period 2>/dev/null

setprop debug.hwui.renderer "" 2>/dev/null
if pm path "$TARGET" >/dev/null 2>&1; then
    cmd package compile -m speed-profile -f "$TARGET" >/dev/null 2>&1
fi

echo "[+] ANGLE Driver & Boost uninstalled and defaults restored."
