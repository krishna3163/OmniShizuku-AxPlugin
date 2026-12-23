#!/system/bin/sh
BOOT_COUNT_FILE="/data/local/tmp/bootloop_protector_axm_count"
count=$(cat "$BOOT_COUNT_FILE" 2>/dev/null || echo "0")
echo "[Bootloop Protector] Current incomplete boot counter: ${count}"
echo "0" > "$BOOT_COUNT_FILE" 2>/dev/null || true
echo "[Bootloop Protector] Counter reset to 0."
