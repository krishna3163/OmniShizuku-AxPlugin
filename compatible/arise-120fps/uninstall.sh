#!/system/bin/sh
settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings delete global user_refresh_rate 2>/dev/null
settings put global window_animation_scale 1.0 2>/dev/null
settings put global transition_animation_scale 1.0 2>/dev/null
settings put global animator_duration_scale 1.0 2>/dev/null
settings put system pointer_speed 0 2>/dev/null
cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1
for pkg in com.garena.game.codm com.mobile.legends; do
    dumpsys deviceidle whitelist "-$pkg" >/dev/null 2>&1
done
echo "[+] ARISE 120FPS uninstalled and defaults restored."
