#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

PKG="com.garena.game.codm"

settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 120 2>/dev/null
settings put system pointer_speed 1 2>/dev/null
settings put global game_performance_mode 1 2>/dev/null

setprop debug.performance.tuning 1 2>/dev/null
setprop debug.performance.profile 1 2>/dev/null
setprop debug.hwui.renderer skgl_vulkan 2>/dev/null

cmd game set --mode 2 --downscale 0.5 "$PKG" 2>/dev/null
echo "[CODM VIP] Safe performance mode applied for $PKG."
