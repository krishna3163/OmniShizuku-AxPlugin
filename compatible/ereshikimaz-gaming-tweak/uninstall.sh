#!/system/bin/sh
PKG="com.garena.game.codm"

settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings put system pointer_speed 0 2>/dev/null
settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null

cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd game set --mode 1 --downscale 1.0 "$PKG" 2>/dev/null
setprop debug.performance.profile 0 2>/dev/null

echo "[ERISHIKIMAZ] Defaults restored cleanly."
