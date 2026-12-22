#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

PKG="com.netease.newspike"

settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 120 2>/dev/null
settings put system pointer_speed 1 2>/dev/null
settings put global game_performance_mode 1 2>/dev/null

setprop debug.performance.tuning 1 2>/dev/null
setprop debug.performance.profile 1 2>/dev/null

cmd device_config put game_overlay "$PKG" mode=2,fps=120 2>/dev/null
echo "[ZOGEN Blood Strike] Safe FPS tuning applied for $PKG."
