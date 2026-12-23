#!/system/bin/sh
BACKUP_FILE="/data/local/tmp/celestial_flinger_flux.bak"
if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "mt_present=$(getprop debug.sf.multithreaded_present 2>/dev/null)"
    echo "fr_prio=$(getprop debug.sf.use_frame_rate_priority 2>/dev/null)"
    echo "no_vsync_off=$(getprop debug.sf.no_vsyncs_on_screen_off 2>/dev/null)"
  } > "$BACKUP_FILE"
fi
setprop debug.sf.multithreaded_present 1 >/dev/null 2>&1 || true
setprop debug.sf.use_frame_rate_priority 1 >/dev/null 2>&1 || true
setprop debug.sf.no_vsyncs_on_screen_off 1 >/dev/null 2>&1 || true
echo "Celestial-Flinger-Flux: applied safe SurfaceFlinger flags."
