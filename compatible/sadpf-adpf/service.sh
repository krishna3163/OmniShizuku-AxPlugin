#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_sadpf"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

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
echo "[SadpF Safe] ADPF CPU hint enabled (target_cpu_time_percent=65)."
