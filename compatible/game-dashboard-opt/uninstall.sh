#!/system/bin/sh

cmd power set-fixed-performance-mode-enabled false >/dev/null 2>&1 || true
cmd power set-adaptive-power-saver-enabled true >/dev/null 2>&1 || true
cmd power set-mode 0 >/dev/null 2>&1 || true
rm -rf /data/local/tmp/omni_game_dashboard_opt
echo "[Game Dashboard Opt] Restored default power mode."
