#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_game_dashboard_opt"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled false >/dev/null 2>&1 || true
cmd power set-mode 0 >/dev/null 2>&1 || true
echo "performance" > "$MODE_FILE"
echo "[Game Dashboard Opt] Performance power mode enabled."
