#!/system/bin/sh
PKG="com.netease.newspike"

settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings put system pointer_speed 0 2>/dev/null
settings delete global game_performance_mode 2>/dev/null

setprop debug.performance.tuning 0 2>/dev/null
setprop debug.performance.profile 0 2>/dev/null

cmd device_config delete game_overlay "$PKG" 2>/dev/null
echo "[ZOGEN Blood Strike] Defaults restored safely (only $PKG game_overlay removed)."
