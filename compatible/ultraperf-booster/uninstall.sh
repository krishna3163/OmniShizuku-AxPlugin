#!/system/bin/sh
# Restore backed-up device_config values and disable fixed performance mode.

STATE_DIR="/data/local/tmp/ultraperf_booster_compat"
BACKUP_FILE="$STATE_DIR/backup.env"
API=$(getprop ro.build.version.sdk 2>/dev/null || echo 0)

get_backup() {
  if [ -f "$BACKUP_FILE" ]; then
    grep "^${1}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-
  fi
}

if [ "$API" -ge 31 ] 2>/dev/null; then
  cmd power set-fixed-performance-mode-enabled false 2>/dev/null || true
fi

if [ -f "$BACKUP_FILE" ]; then
  for k in max_cached_processes max_empty_time_millis; do
    orig=$(get_backup "$k")
    if [ -n "$orig" ] && [ "$orig" != "null" ]; then
      cmd device_config put activity_manager "$k" "$orig" 2>/dev/null || true
    else
      cmd device_config delete activity_manager "$k" 2>/dev/null || true
    fi
  done
fi

rm -rf "$STATE_DIR" 2>/dev/null || true
cmd notification post -S bigtext -t 'UltraPerfBooster (Compat)' 'upb_compat' 'Restored defaults and uninstalled.' >/dev/null 2>&1 || true
