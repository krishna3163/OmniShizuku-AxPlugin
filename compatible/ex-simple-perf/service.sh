#!/system/bin/sh
STATE_DIR="/data/local/tmp/ex_simple_perf"
BACKUP_PROPS="$STATE_DIR/props.bak"
mkdir -p "$STATE_DIR"

save_prop() {
  key="$1"
  if [ ! -f "$BACKUP_PROPS" ] || ! grep -q "^${key}=" "$BACKUP_PROPS" 2>/dev/null; then
    echo "${key}=$(getprop "$key" 2>/dev/null)" >> "$BACKUP_PROPS"
  fi
}

apply_prop() {
  save_prop "$1"
  setprop "$1" "$2" 2>/dev/null || true
}

apply_prop debug.sf.enable_adpf_cpu_hint true
apply_prop debug.fwk.enable_adpf_cpu_hint true
apply_prop debug.sf.send_early_power_session_hint true
apply_prop debug.sf.send_late_power_session_hint false
apply_prop debug.sf.enable_planner_prediction true
apply_prop debug.sf.normalize_hint_session_durations true
apply_prop debug.hwc.normalize_hint_session_durations true
apply_prop debug.sf.set_idle_timer_ms 10000
apply_prop debug.sf.multithreaded_present 1
apply_prop debug.sf.use_frame_rate_priority 1

cmd power set-mode 0 2>/dev/null || true
cmd power set-adaptive-power-saver-enabled false 2>/dev/null || true
echo "perf" > "$STATE_DIR/mode"
echo "EX-SIMPLE Performance (Safe Edition): Performance mode enabled."
