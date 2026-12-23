#!/system/bin/sh
# OmniShizuku-compatible safe performance profile (no thermal override, no fake battery temp)

MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

echo "[AutoPerf v6.4] Applying safe ADPF & SurfaceFlinger hints..."

# Safe power & display preferences
cmd display set-match-content-frame-rate-pref 2 2>/dev/null
cmd power set-adaptive-power-saver-enabled false 2>/dev/null
cmd power set-fixed-performance-mode-enabled true 2>/dev/null

# ADPF / SurfaceFlinger hints
setprop debug.sf.enable_adpf_cpu_hint true 2>/dev/null
setprop debug.fwk.enable_adpf_cpu_hint true 2>/dev/null
setprop debug.sf.send_early_power_session_hint true 2>/dev/null
setprop debug.sf.send_late_power_session_hint false 2>/dev/null
setprop debug.sf.enable_planner_prediction true 2>/dev/null
setprop debug.sf.normalize_hint_session_durations true 2>/dev/null
setprop debug.hwc.normalize_hint_session_durations true 2>/dev/null

setprop debug.egl.hw 1 2>/dev/null
setprop debug.sf.hw 1 2>/dev/null
setprop debug.sf.multithreaded_present 1 2>/dev/null
setprop debug.sf.use_frame_rate_priority 1 2>/dev/null
setprop debug.sf.latch_unsignaled true 2>/dev/null
setprop debug.sf.use_phase_offsets_as_durations 1 2>/dev/null

# Safe UI/gaming settings (keeps captive portal & thermal safety intact)
settings put secure speed_mode_enable 1 2>/dev/null
settings put global adaptive_battery_management_enabled 0 2>/dev/null

echo "[AutoPerf v6.4] Safe performance mode active."
