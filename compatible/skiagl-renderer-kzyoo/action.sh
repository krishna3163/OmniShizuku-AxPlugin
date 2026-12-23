#!/system/bin/sh
# Show active graphics pipeline and toggle SkiaGL vs backed-up defaults.

STATE_DIR="/data/local/tmp/skiagl_renderer_kzyoo"
BACKUP_FILE="$STATE_DIR/backup.env"

get_backup() {
  safe_key=$(printf '%s' "$1" | tr '.' '_')
  if [ -f "$BACKUP_FILE" ]; then
    grep "^${safe_key}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-
  fi
}

CUR=$(getprop debug.hwui.renderer 2>/dev/null || printf '')
if [ "$CUR" = "skiagl" ]; then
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
  echo "[SkiaGL] Restored previous renderer properties."
else
  sh "$(dirname "$0")/service.sh"
  echo "[SkiaGL] Applied skiagl / skiaglthreaded backend."
fi

echo "Current debug.hwui.renderer: $(getprop debug.hwui.renderer 2>/dev/null)"
echo "Current debug.renderengine.backend: $(getprop debug.renderengine.backend 2>/dev/null)"
dumpsys gfxinfo 2>/dev/null | grep -m 3 "Pipeline" || true
