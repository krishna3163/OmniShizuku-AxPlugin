#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_sadpf"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "on" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        setprop debug.hwui.use_hint_manager "$USE_HINT" >/dev/null 2>&1 || true
        setprop debug.sf.enable_adpf_cpu_hint "$ADPF_SF" >/dev/null 2>&1 || true
        setprop debug.hwui.target_cpu_time_percent "$CPU_TARGET" >/dev/null 2>&1 || true
    fi
    echo "off" > "$MODE_FILE"
    echo "[SadpF Safe] Restored original ADPF settings."
else
    if [ ! -f "$BACKUP_FILE" ]; then
        {
            echo "USE_HINT=$(getprop debug.hwui.use_hint_manager 2>/dev/null)"
            echo "ADPF_SF=$(getprop debug.sf.enable_adpf_cpu_hint 2>/dev/null)"
            echo "CPU_TARGET=$(getprop debug.hwui.target_cpu_time_percent 2>/dev/null)"
        } > "$BACKUP_FILE"
    fi
    setprop debug.hwui.use_hint_manager true >/dev/null 2>&1 || true
    setprop debug.sf.enable_adpf_cpu_hint true >/dev/null 2>&1 || true
    setprop debug.hwui.target_cpu_time_percent 65 >/dev/null 2>&1 || true
    echo "on" > "$MODE_FILE"
    echo "[SadpF Safe] Enabled ADPF CPU hint (target_cpu_time_percent=65)."
fi
