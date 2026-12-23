#!/system/bin/sh
# Celestial Render FlowX (Safe Edition) - OmniShizuku / Shizuku compatible
# Only applies reversible userspace SurfaceFlinger/HWUI flags and props.
MODDIR="${0%/*}"
STATE_DIR="/data/local/tmp/celestial_render_flowx"
BACKUP_PROPS="$STATE_DIR/props.bak"
BACKUP_DC="$STATE_DIR/device_config.bak"
mkdir -p "$STATE_DIR"

SDK="$(getprop ro.build.version.sdk 2>/dev/null)"
[ -z "$SDK" ] && SDK=0

save_prop() {
  key="$1"
  if [ ! -f "$BACKUP_PROPS" ] || ! grep -q "^${key}=" "$BACKUP_PROPS" 2>/dev/null; then
    val="$(getprop "$key" 2>/dev/null)"
    echo "${key}=${val}" >> "$BACKUP_PROPS"
  fi
}

apply_prop() {
  key="$1"
  val="$2"
  save_prop "$key"
  setprop "$key" "$val" 2>/dev/null || true
}

save_dc() {
  ns="$1"
  key="$2"
  if [ ! -f "$BACKUP_DC" ] || ! grep -q "^${ns}/${key}=" "$BACKUP_DC" 2>/dev/null; then
    val="$(cmd device_config get "$ns" "$key" 2>/dev/null)"
    echo "${ns}/${key}=${val}" >> "$BACKUP_DC"
  fi
}

apply_dc() {
  ns="$1"
  key="$2"
  val="$3"
  save_dc "$ns" "$key"
  cmd device_config override "$ns" "$key" "$val" 2>/dev/null || true
}

# Safe non-persistent rendering hints
apply_prop debug.hwui.use_buffer_age true
apply_prop debug.hwui.use_partial_updates true
apply_prop debug.hwui.skip_empty_damage true
apply_prop debug.hwui.render_dirty_regions false
apply_prop debug.hwui.skia_tracing_enabled false
apply_prop debug.hwui.skia_use_perfetto_track_events false
apply_prop debug.renderengine.skia_tracing_enabled false
apply_prop debug.renderengine.skia_use_perfetto_track_events false
apply_prop debug.sf.use_frame_rate_priority 1
apply_prop debug.sf.enable_adpf_cpu_hint true
apply_prop debug.fwk.enable_adpf_cpu_hint true

# Safe Android 14+ SurfaceFlinger & HWUI device_config flags
if [ "$SDK" -ge 34 ]; then
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.graphite_renderengine true
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.fp16_client_target true
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.multithreaded_present true
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.enable_layer_command_batching true
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.enable_small_area_detection true
  apply_dc core_graphics com.android.graphics.surfaceflinger.flags.allow_n_vsyncs_in_targeter true
  apply_dc core_graphics com.android.graphics.hwui.flags.clip_shader true
  apply_dc core_graphics com.android.graphics.hwui.flags.draw_region false
  apply_dc core_graphics com.android.graphics.hwui.flags.animate_hdr_transitions false
fi

echo "enabled" > "$STATE_DIR/state"
echo "Celestial Render FlowX (Safe Edition) applied."
