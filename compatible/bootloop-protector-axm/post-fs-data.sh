#!/system/bin/sh
# Bootloop Protector AXM (Compat) — cleaned for OmniShizuku/AxManager.

BOOT_COUNT_FILE="/data/local/tmp/bootloop_protector_axm_count"
MODULES_DIR="/data/user_de/0/com.android.shell/axeron/plugins"

if [ ! -f "$BOOT_COUNT_FILE" ]; then
  echo "1" > "$BOOT_COUNT_FILE" 2>/dev/null || true
  exit 0
fi

count=$(cat "$BOOT_COUNT_FILE" 2>/dev/null || echo "0")
case "$count" in
  ''|*[!0-9]*) count=0 ;;
esac
count=$((count + 1))
echo "$count" > "$BOOT_COUNT_FILE" 2>/dev/null || true

if [ "$count" -ge 3 ] && [ -d "$MODULES_DIR" ]; then
  for dir in "$MODULES_DIR"/*; do
    [ -d "$dir" ] || continue
    base=$(basename "$dir")
    case "$base" in
      bootloop_protector_axm|Tohru-Honda) continue ;;
    esac
    touch "$dir/disable" 2>/dev/null || true
  done
  cmd notification post -S bigtext -t 'Bootloop Protector' 'blp_axm' 'Detected 3 incomplete boots; disabled other plugins.' >/dev/null 2>&1 || true
fi
