#!/system/bin/sh
# Ultra Performance Booster (Compat) — cleaned from v3.0 by @SuperChrisss.
# Applies safe non-root Android 12+ performance hint and device_config tuning.

STATE_DIR="/data/local/tmp/ultraperf_booster_compat"
BACKUP_FILE="$STATE_DIR/backup.env"
mkdir -p "$STATE_DIR" 2>/dev/null || true

API=$(getprop ro.build.version.sdk 2>/dev/null || echo 0)

if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "max_cached_processes=$(cmd device_config get activity_manager max_cached_processes 2>/dev/null)"
    echo "max_empty_time_millis=$(cmd device_config get activity_manager max_empty_time_millis 2>/dev/null)"
  } > "$BACKUP_FILE" 2>/dev/null || true
fi

cmd device_config put activity_manager max_cached_processes 16 2>/dev/null || true
cmd device_config put activity_manager max_empty_time_millis 900000 2>/dev/null || true

if [ "$API" -ge 31 ] 2>/dev/null; then
  cmd power set-fixed-performance-mode-enabled true 2>/dev/null || true
fi

echo "active" > "$STATE_DIR/mode" 2>/dev/null || true
cmd notification post -S bigtext -t 'UltraPerfBooster (Compat)' 'upb_compat' 'Enabled safe performance mode (on-demand, no daemon).' >/dev/null 2>&1 || true
