#!/system/bin/sh
# OmniShizuku-compatible service.sh for ARISE System VIP Engine v3.0

LOG_PREFIX="[ARISE VIP V3]"
log() {
  echo "${LOG_PREFIX} $1"
}

MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

get_ram() {
  awk '/MemTotal/ {print $2}' /proc/meminfo 2>/dev/null || echo 4000000
}

get_cpu() {
  cat /sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq 2>/dev/null || echo 1500000
}

RAM_KB=$(get_ram)
CPU_MAX_FREQ=$(get_cpu)
ANDROID_VER=$(getprop ro.build.version.release 2>/dev/null)

if [ "$RAM_KB" -ge 8000000 ] && [ "$CPU_MAX_FREQ" -ge 2600000 ]; then
  DOWNSCALE=0.55
  CLASS="HIGH-END"
elif [ "$RAM_KB" -ge 6000000 ]; then
  DOWNSCALE=0.49
  CLASS="UPPER-MID"
elif [ "$RAM_KB" -ge 4000000 ]; then
  DOWNSCALE=0.47
  CLASS="MID"
else
  DOWNSCALE=0.44
  CLASS="LOW-END"
fi

log "RAM=${RAM_KB}KB | CPU=${CPU_MAX_FREQ} | Android=${ANDROID_VER} | Class=${CLASS} | Downscale=${DOWNSCALE}"

# Smooth animations off
settings put global window_animation_scale 0 2>/dev/null
settings put global transition_animation_scale 0 2>/dev/null
settings put global animator_duration_scale 0 2>/dev/null

# Display & frame pacing
cmd display set-match-content-frame-rate-pref 1 2>/dev/null
device_config put surface_flinger refresh_rate_switching true 2>/dev/null
device_config put surface_flinger frame_rate_override 1 2>/dev/null

# Android game performance flags (ADPF)
cmd device_config override game android.os.adpf_prefer_power_efficiency false 2>/dev/null
cmd device_config override game android.os.adpf_hwui_gpu true 2>/dev/null
device_config put game frame_rate_throttling false 2>/dev/null

# Memory & touch responsiveness (Shizuku-safe only)
cmd activity memory-factor set 0 2>/dev/null
settings put global settings_enable_monitor_phantom_procs false 2>/dev/null
settings put global cached_apps_freezer 1 2>/dev/null
settings put secure long_press_timeout 180 2>/dev/null
settings put secure multi_press_timeout 150 2>/dev/null
settings put system pointer_speed 7 2>/dev/null

# Safe SurfaceFlinger & HWUI debug properties
setprop debug.stagefright.ccodec 4 2>/dev/null
setprop debug.sf.early_phase_offset_ns 500000 2>/dev/null
setprop debug.sf.late_phase_offset_ns 1500000 2>/dev/null
setprop debug.sf.frame_rate_multiple_threshold 60 2>/dev/null
setprop debug.hwui.use_hint_manager true 2>/dev/null
setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
setprop debug.hwui.render_dirty_regions false 2>/dev/null

# Optional game driver/overlay hint for user-installed apps
for pkg in $(cmd package list packages -3 2>/dev/null | cut -f2 -d:); do
  cmd game mode performance "$pkg" 2>/dev/null
done

log "Applied safe ARISE VIP V3 optimizations (class: $CLASS)."
