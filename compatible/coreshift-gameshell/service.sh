#!/system/bin/sh
# CoreShift GameShell (Safe Edition) - OmniShizuku / Shizuku compatible
STATE_DIR="/data/local/tmp/coreshift_gameshell"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_SETTINGS="$STATE_DIR/settings.bak"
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

save_setting() {
  ns="$1"; key="$2"
  if [ ! -f "$BACKUP_SETTINGS" ] || ! grep -q "^${ns}/${key}=" "$BACKUP_SETTINGS" 2>/dev/null; then
    echo "${ns}/${key}=$(settings get "$ns" "$key" 2>/dev/null)" >> "$BACKUP_SETTINGS"
  fi
}

apply_setting() {
  save_setting "$1" "$2"
  settings put "$1" "$2" "$3" 2>/dev/null || true
}

# Safe ADPF / HWUI / SurfaceFlinger game hints
apply_prop debug.sf.enable_adpf_cpu_hint true
apply_prop debug.sf.enable_planner_prediction true
apply_prop debug.sf.use_frame_rate_priority 1
apply_prop debug.sf.predict_hwc_composition_strategy 1
apply_prop debug.hwui.use_hint_manager true
apply_prop debug.hwui.skip_empty_damage true
apply_prop debug.hwui.use_buffer_age true
apply_prop debug.hwui.use_partial_updates true
apply_prop debug.egl.blobcache.multifile true
apply_prop debug.egl.callstack false
apply_prop debug.choreographer.frameslog false
apply_prop debug.choreographer.janklog false

# Snappy reversible animations
apply_setting global window_animation_scale 0.5
apply_setting global transition_animation_scale 0.5
apply_setting global animator_duration_scale 0.5

# Disable adaptive power saver while gaming (reversible)
cmd power set-adaptive-power-saver-enabled false 2>/dev/null || true

echo "game" > "$STATE_DIR/mode"
echo "CoreShift GameShell (Safe Edition): Game Mode enabled."
