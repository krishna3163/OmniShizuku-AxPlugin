#!/system/bin/sh
PKG="com.garena.game.codm"

settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings put system pointer_speed 0 2>/dev/null
settings delete global game_performance_mode 2>/dev/null

setprop debug.performance.tuning 0 2>/dev/null
setprop debug.performance.profile 0 2>/dev/null
setprop debug.hwui.renderer "" 2>/dev/null

cmd game set --mode 1 --downscale 1.0 "$PKG" 2>/dev/null
echo "[CODM VIP] Defaults restored safely (com.android.angle untouched)."
