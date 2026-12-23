#!/system/bin/sh
settings delete system peak_refresh_rate 2>/dev/null
settings delete system user_refresh_rate 2>/dev/null
settings delete system min_refresh_rate 2>/dev/null
echo "[BR-FPS] Refresh rate overrides cleared."
