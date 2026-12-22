#!/system/bin/sh
for pkg in com.garena.game.codm com.mobile.legends com.activision.callofduty.shooter; do
    cmd device_config delete game_overlay "$pkg" 2>/dev/null
done
echo "[+] AUTO-PRELOAD game_overlay overrides removed."
