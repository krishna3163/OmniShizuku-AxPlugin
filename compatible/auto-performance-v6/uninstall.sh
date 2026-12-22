#!/system/bin/sh
# Clean rollback for Auto Performance v6.4.0

echo "[AutoPerf v6.4] Restoring defaults..."

cmd display set-match-content-frame-rate-pref 0 2>/dev/null
cmd power set-fixed-performance-mode-enabled false 2>/dev/null
cmd power set-adaptive-power-saver-enabled true 2>/dev/null

setprop debug.sf.enable_adpf_cpu_hint false 2>/dev/null
setprop debug.fwk.enable_adpf_cpu_hint false 2>/dev/null
setprop debug.sf.send_early_power_session_hint false 2>/dev/null
setprop debug.sf.enable_planner_prediction false 2>/dev/null
setprop debug.sf.normalize_hint_session_durations false 2>/dev/null
setprop debug.hwc.normalize_hint_session_durations false 2>/dev/null

setprop debug.sf.use_frame_rate_priority 0 2>/dev/null
setprop debug.sf.latch_unsignaled false 2>/dev/null
setprop debug.sf.use_phase_offsets_as_durations 0 2>/dev/null

settings delete secure speed_mode_enable 2>/dev/null
settings put global adaptive_battery_management_enabled 1 2>/dev/null

echo "[AutoPerf v6.4] Defaults restored cleanly."
