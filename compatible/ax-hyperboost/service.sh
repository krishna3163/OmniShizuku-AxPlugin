#!/system/bin/sh
MODDIR=${0%/*}
CONF="$MODDIR/config/profile.conf"
PROFILE="balanced"
[ -f "$CONF" ] && PROFILE=$(awk -F= '/^current_profile=/ {print $2}' "$CONF")

case "$PROFILE" in
  battery)
    cmd power set-adaptive-power-saver-enabled true 2>/dev/null
    cmd power set-fixed-performance-mode-enabled false 2>/dev/null
    cmd display set-match-content-frame-rate-pref 0 2>/dev/null
    settings put global adaptive_battery_management_enabled 1 2>/dev/null
    ;;
  balanced)
    cmd power set-adaptive-power-saver-enabled true 2>/dev/null
    cmd power set-fixed-performance-mode-enabled false 2>/dev/null
    cmd display set-match-content-frame-rate-pref 1 2>/dev/null
    settings put global cached_apps_freezer 1 2>/dev/null
    ;;
  gaming)
    cmd power set-adaptive-power-saver-enabled false 2>/dev/null
    cmd power set-fixed-performance-mode-enabled true 2>/dev/null
    cmd display set-match-content-frame-rate-pref 2 2>/dev/null
    setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
    setprop debug.hwui.use_hint_manager true 2>/dev/null
    ;;
  extreme)
    cmd power set-adaptive-power-saver-enabled false 2>/dev/null
    cmd power set-fixed-performance-mode-enabled true 2>/dev/null
    cmd display set-match-content-frame-rate-pref 2 2>/dev/null
    settings put global window_animation_scale 0.5 2>/dev/null
    settings put global transition_animation_scale 0.5 2>/dev/null
    settings put global animator_duration_scale 0.5 2>/dev/null
    setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
    setprop debug.hwui.use_hint_manager true 2>/dev/null
    ;;
esac

echo "[AX HyperBoost] Active profile: $PROFILE"
