#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_sadpf"
BACKUP_FILE="$STATE_DIR/backup.env"

if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.hwui.use_hint_manager "$USE_HINT" >/dev/null 2>&1 || true
    setprop debug.sf.enable_adpf_cpu_hint "$ADPF_SF" >/dev/null 2>&1 || true
    setprop debug.hwui.target_cpu_time_percent "$CPU_TARGET" >/dev/null 2>&1 || true
fi
rm -rf "$STATE_DIR"
echo "[SadpF Safe] Restored original ADPF settings."
