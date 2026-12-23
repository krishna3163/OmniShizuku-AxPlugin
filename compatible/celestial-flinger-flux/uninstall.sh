#!/system/bin/sh
BACKUP_FILE="/data/local/tmp/celestial_flinger_flux.bak"
if [ -f "$BACKUP_FILE" ]; then
  . "$BACKUP_FILE"
  setprop debug.sf.multithreaded_present "$mt_present" >/dev/null 2>&1 || true
  setprop debug.sf.use_frame_rate_priority "$fr_prio" >/dev/null 2>&1 || true
  setprop debug.sf.no_vsyncs_on_screen_off "$no_vsync_off" >/dev/null 2>&1 || true
  rm -f "$BACKUP_FILE"
fi
echo "Celestial-Flinger-Flux: uninstalled and restored."
