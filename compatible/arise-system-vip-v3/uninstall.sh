#!/system/bin/sh
# Safe rollback for ARISE System VIP Engine v3.0 (no GMS permission revokes, no drop_caches)

echo "[ARISE VIP V3] Restoring defaults..."

settings put global window_animation_scale 1 2>/dev/null
settings put global transition_animation_scale 1 2>/dev/null
settings put global animator_duration_scale 1 2>/dev/null

cmd display set-match-content-frame-rate-pref 0 2>/dev/null
device_config delete surface_flinger refresh_rate_switching 2>/dev/null
device_config delete surface_flinger frame_rate_override 2>/dev/null

cmd device_config reset game android.os.adpf_prefer_power_efficiency 2>/dev/null
cmd device_config reset game android.os.adpf_hwui_gpu 2>/dev/null
device_config delete game frame_rate_throttling 2>/dev/null

cmd activity memory-factor set 1 2>/dev/null
settings put global settings_enable_monitor_phantom_procs true 2>/dev/null
settings delete global cached_apps_freezer 2>/dev/null
settings delete secure long_press_timeout 2>/dev/null
settings delete secure multi_press_timeout 2>/dev/null
settings put system pointer_speed 5 2>/dev/null

setprop debug.stagefright.ccodec 0 2>/dev/null
setprop debug.sf.early_phase_offset_ns 0 2>/dev/null
setprop debug.sf.late_phase_offset_ns 0 2>/dev/null
setprop debug.sf.frame_rate_multiple_threshold 0 2>/dev/null
setprop debug.hwui.use_hint_manager false 2>/dev/null
setprop debug.sf.use_frame_rate_priority 0 2>/dev/null
setprop debug.hwui.render_dirty_regions true 2>/dev/null

for pkg in $(cmd package list packages -3 2>/dev/null | cut -f2 -d:); do
  cmd game mode standard "$pkg" 2>/dev/null
done

echo "[ARISE VIP V3] Defaults restored cleanly."
