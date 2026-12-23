#!/system/bin/sh
# SkiaGL Renderer (Compat) — MIT by kazuyoo, cleaned for OmniShizuku/AxManager.
# Safely applies SkiaGL HWUI/RenderEngine properties and backs up prior values.

STATE_DIR="/data/local/tmp/skiagl_renderer_kzyoo"
BACKUP_FILE="$STATE_DIR/backup.env"
mkdir -p "$STATE_DIR" 2>/dev/null || true

backup_prop() {
  key="$1"
  safe_key=$(printf '%s' "$key" | tr '.' '_')
  val=$(getprop "$key" 2>/dev/null || printf '')
  printf "%s=%s\n" "$safe_key" "$val" >> "$BACKUP_FILE"
}

if [ ! -f "$BACKUP_FILE" ]; then
  : > "$BACKUP_FILE" 2>/dev/null || true
  for p in \
    debug.hwui.renderer \
    debug.renderengine.vulkan \
    debug.renderengine.backend \
    debug.renderengine.capture_skia_ms \
    debug.renderengine.skia_atrace_enabled \
    debug.renderengine.skia_tracing_enabled \
    debug.renderengine.skia_use_perfetto_track_events \
    debug.hwui.skia_tracing_enabled \
    debug.hwui.skia_use_perfetto_track_events
  do
    backup_prop "$p"
  done
fi

setprop debug.hwui.renderer skiagl 2>/dev/null || true
setprop debug.renderengine.vulkan false 2>/dev/null || true
setprop debug.renderengine.backend skiaglthreaded 2>/dev/null || true
setprop debug.renderengine.capture_skia_ms 0 2>/dev/null || true
setprop debug.renderengine.skia_atrace_enabled false 2>/dev/null || true
setprop debug.renderengine.skia_tracing_enabled false 2>/dev/null || true
setprop debug.renderengine.skia_use_perfetto_track_events false 2>/dev/null || true
setprop debug.hwui.skia_tracing_enabled false 2>/dev/null || true
setprop debug.hwui.skia_use_perfetto_track_events false 2>/dev/null || true

cmd notification post -S bigtext -t 'SkiaGL Renderer (Compat)' 'skiagl_kzyoo' 'Applied SkiaGL backend (reopen apps to take effect).' >/dev/null 2>&1 || true
