#!/system/bin/sh
# Save per-key default SurfaceFlinger debug properties once.

STATE_DIR="/data/local/tmp/sfrevert_redvel"
BACKUP_FILE="$STATE_DIR/backup.env"
mkdir -p "$STATE_DIR" 2>/dev/null || true

if [ ! -f "$BACKUP_FILE" ]; then
  : > "$BACKUP_FILE" 2>/dev/null || true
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
    val=$(getprop "$p" 2>/dev/null || printf '')
    printf "%s=%s\n" "$safe_key" "$val" >> "$BACKUP_FILE"
  done
fi
