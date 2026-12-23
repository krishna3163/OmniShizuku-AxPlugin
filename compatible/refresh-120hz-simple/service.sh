#!/system/bin/sh
settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 120 2>/dev/null
settings put global user_refresh_rate 120 2>/dev/null
echo "[+] 120Hz refresh rate settings applied."
