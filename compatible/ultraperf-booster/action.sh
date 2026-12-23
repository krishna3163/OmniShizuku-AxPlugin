#!/system/bin/sh
# Toggle safe performance mode on/off and restore backed-up device_config values.

STATE_DIR="/data/local/tmp/ultraperf_booster_compat"
BACKUP_FILE="$STATE_DIR/backup.env"
API=$(getprop ro.build.version.sdk 2>/dev/null || echo 0)

get_backup() {
  if [ -f "$BACKUP_FILE" ]; then
    grep "^${1}=" "$BACKUP_FILE" 2>/dev/null | head -n 1 | cut -d'=' -f2-
  fi
}

CUR=$(cat "$STATE_DIR/mode" 2>/dev/null || echo "off")
if [ "$CUR" = "active" ]; then
  if [ "$API" -ge 31 ] 2>/dev/null; then
    cmd power set-fixed-performance-mode-enabled false 2>/dev/null || true
  fi
  for k in max_cached_processes max_empty_time_millis; do
    orig=$(get_backup "$k")
    if [ -n "$orig" ] && [ "$orig" != "null" ]; then
      cmd device_config put activity_manager "$k" "$orig" 2>/dev/null || true
    else
      cmd device_config delete activity_manager "$k" 2>/dev/null || true
    fi
  done
  echo "off" > "$STATE_DIR/mode" 2>/dev/null || true
  echo "[UltraPerfBooster] Performance mode OFF — defaults restored."
else
  sh "$(dirname "$0")/service.sh"
  echo "[UltraPerfBooster] Performance mode ON."
fi
