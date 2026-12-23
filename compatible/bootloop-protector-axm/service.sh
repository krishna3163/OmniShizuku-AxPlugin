#!/system/bin/sh
BOOT_COUNT_FILE="/data/local/tmp/bootloop_protector_axm_count"
(
  sleep 30
  echo "0" > "$BOOT_COUNT_FILE" 2>/dev/null || true
) &
