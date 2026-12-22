#!/system/bin/sh
# Default startup: apply gaming profile safely
MODDIR="${0%/*}"
settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 120 2>/dev/null
settings put global peak_refresh_rate 120 2>/dev/null
echo "mode=game" > /data/local/tmp/game_changer_state.txt 2>/dev/null
echo "[+] 120Hz Game Changer service applied."
