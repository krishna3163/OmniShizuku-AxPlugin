#!/system/bin/sh
settings delete system peak_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
settings delete global user_refresh_rate 2>/dev/null
echo "[+] Refresh rate overrides removed."
