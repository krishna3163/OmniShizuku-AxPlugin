#!/system/bin/sh
device_config delete activity_manager use_compaction 2>/dev/null
rm -rf /data/local/tmp/auto_ex_ef 2>/dev/null
echo "[+] AUTO EX/EF uninstalled and defaults restored."
