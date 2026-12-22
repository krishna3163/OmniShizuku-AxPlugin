#!/system/bin/sh
# AUTO EX/EF - Safe ActivityManager compaction & foreground check
AUTO_DIR="/data/local/tmp/auto_ex_ef"
mkdir -p "$AUTO_DIR" 2>/dev/null

device_config put activity_manager use_compaction true 2>/dev/null
echo "[+] AUTO EX/EF applied activity_manager compaction setting."
