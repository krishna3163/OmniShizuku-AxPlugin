#!/system/bin/sh
TARGET="com.garena.game.codm"
ANDROID_VER="$(getprop ro.build.version.release 2>/dev/null)"

# ANGLE driver for CODM
if pm path "$TARGET" >/dev/null 2>&1; then
    settings put global angle_gl_driver_selection_pkgs "$TARGET" 2>/dev/null
    settings put global angle_gl_driver_selection_values angle 2>/dev/null
    cmd package compile -m speed -f "$TARGET" >/dev/null 2>&1
    echo "[+] Enabled ANGLE GL driver for $TARGET"
else
    echo "[!] $TARGET not installed; skipped ANGLE package binding."
fi

# Safe graphics & display tuning
setprop debug.hwui.renderer skiagl 2>/dev/null
settings put system peak_refresh_rate 120.0 2>/dev/null
settings put system min_refresh_rate 120.0 2>/dev/null
settings put global wifi_power_save 0 2>/dev/null

# Touch responsiveness
settings put secure long_press_timeout 250 2>/dev/null
settings put secure multi_press_timeout 200 2>/dev/null
settings put secure tap_duration_threshold 0.0 2>/dev/null
settings put secure touch_blocking_period 0.0 2>/dev/null

# Android 14+ ADPF game flags (optional)
if [ "${ANDROID_VER:-0}" -ge 14 ] 2>/dev/null; then
    cmd device_config override game android.os.adpf_prefer_power_efficiency false 2>/dev/null
    cmd device_config override game android.os.adpf_hwui_gpu true 2>/dev/null
fi

echo "[+] ANGLE Driver & Boost applied safely (no apps uninstalled, Google untouched)."
