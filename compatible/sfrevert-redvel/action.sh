#!/system/bin/sh
# Restore backed-up SurfaceFlinger debug duration/offset properties.

STATE_DIR="/data/local/tmp/sfrevert_redvel"
BACKUP_FILE="$STATE_DIR/backup.env"

if [ ! -f "$BACKUP_FILE" ]; then
  sh "$(dirname "$0")/post-fs-data.sh" 2>/dev/null || true
  echo "[RedVelsf] Saved current SurfaceFlinger defaults as baseline."
  exit 0
fi

for p in \
  debug.sf.early.app.duration \
  debug.sf.earlyGl.app.duration \
  debug.sf.early_app_phase_offset_ns \
  debug.sf.early_gl_app_phase_offset_ns \
  debug.sf.high_fps_early_app_phase_offset_ns \
  debug.sf.high_fps_early_gl_app_phase_offset_ns \
  debug.sf.high_fps_late_app_phase_offset_ns \
  debug.sf.late.app.duration \
  debug.sf.early.sf.duration \
  debug.sf.earlyGl.sf.duration \
  debug.sf.early_gl_phase_offset_ns \
  debug.sf.early_phase_offset_ns \
  debug.sf.high_fps_early_gl_phase_offset_ns \
  debug.sf.high_fps_early_phase_offset_ns \
  debug.sf.high_fps_late_sf_phase_offset_ns \
  debug.sf.late.sf.duration \
  debug.sf.hwc.min.duration
do
  safe_key=$(printf '%s' "$p" | tr '.' '_')
  orig=$(grep "^${safe_key}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-)
  setprop "$p" "${orig:-}" 2>/dev/null || true
done

echo "[RedVelsf] Restored saved SurfaceFlinger debug properties."
