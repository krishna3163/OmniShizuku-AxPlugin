#!/system/bin/sh
# Refresh rate (120Hz peak, 60Hz min fallback)
settings put system peak_refresh_rate 120 2>/dev/null
settings put system min_refresh_rate 60 2>/dev/null
settings put global user_refresh_rate 120 2>/dev/null

# Smooth animations
settings put global window_animation_scale 0.5 2>/dev/null
settings put global transition_animation_scale 0.5 2>/dev/null
settings put global animator_duration_scale 0.5 2>/dev/null

# Touch response
settings put system pointer_speed 7 2>/dev/null

# Game priority mode & Doze whitelist (only if installed)
for pkg in com.garena.game.codm com.mobile.legends; do
    if pm path "$pkg" >/dev/null 2>&1; then
        cmd game set --mode 2 "$pkg" >/dev/null 2>&1
        dumpsys deviceidle whitelist "+$pkg" >/dev/null 2>&1
    fi
done

cmd power set-fixed-performance-mode-enabled true >/dev/null 2>&1
echo "[+] ARISE 120FPS performance settings applied."
