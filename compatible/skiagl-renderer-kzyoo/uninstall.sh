#!/system/bin/sh
# Restore backed-up renderer properties and remove state directory.

STATE_DIR="/data/local/tmp/skiagl_renderer_kzyoo"
BACKUP_FILE="$STATE_DIR/backup.env"

get_backup() {
  safe_key=$(printf '%s' "$1" | tr '.' '_')
  if [ -f "$BACKUP_FILE" ]; then
    grep "^${safe_key}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-
  fi
}

if [ -f "$BACKUP_FILE" ]; then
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
    orig=$(get_backup "$p")
    setprop "$p" "${orig:-}" 2>/dev/null || true
  done
fi

rm -rf "$STATE_DIR" 2>/dev/null || true
cmd notification post -S bigtext -t 'SkiaGL Renderer (Compat)' 'skiagl_kzyoo' 'Restored defaults and uninstalled.' >/dev/null 2>&1 || true
