#!/system/bin/sh
# Safe game overlay helper (replaces loop with force-stop com.android.shell & disown)
LOADING_BOOST=1073741824
for pkg in com.garena.game.codm com.mobile.legends com.activision.callofduty.shooter; do
    if pm path "$pkg" >/dev/null 2>&1; then
        cmd device_config put game_overlay "$pkg" "mode=2,downscaleFactor=0.9,fps=120,loadingBoost=$LOADING_BOOST" 2>/dev/null
        echo "[+] Applied safe game_overlay boost for $pkg"
    fi
done
echo "[+] AUTO-PRELOAD applied safely (shell process untouched)."
