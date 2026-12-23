#!/system/bin/sh
STATE_DIR="/data/local/tmp/ex_simple_perf"
BACKUP_PROPS="$STATE_DIR/props.bak"

if [ -f "$BACKUP_PROPS" ]; then
  while IFS='=' read -r key val; do
    [ -z "$key" ] && continue
    setprop "$key" "$val" 2>/dev/null || true
  done < "$BACKUP_PROPS"
fi

cmd power set-adaptive-power-saver-enabled true 2>/dev/null || true
rm -rf "$STATE_DIR"
echo "EX-SIMPLE Performance (Safe Edition): Normal mode restored."
