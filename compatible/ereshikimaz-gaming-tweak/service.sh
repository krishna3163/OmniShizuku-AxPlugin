#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

PKG="com.garena.game.codm"

settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 120 2>/dev/null
settings put system pointer_speed 1 2>/dev/null
settings put global window_animation_scale 0.5 2>/dev/null
settings put global transition_animation_scale 0.5 2>/dev/null
settings put global animator_duration_scale 0.5 2>/dev/null

cmd power set-fixed-performance-mode-enabled true 2>/dev/null
cmd game set --mode 2 --downscale 0.7 "$PKG" 2>/dev/null
setprop debug.performance.profile 1 2>/dev/null

echo "[ERISHIKIMAZ] Safe gaming boost applied."
