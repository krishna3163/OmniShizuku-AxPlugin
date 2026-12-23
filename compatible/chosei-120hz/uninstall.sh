#!/system/bin/sh
# 120Hz Game Changer - Safe Reset

for key in peak_refresh_rate min_refresh_rate refresh_rate user_refresh_rate POWER_SAVE_MODE_OPEN; do
    settings delete system "$key" 2>/dev/null
    settings delete secure "$key" 2>/dev/null
    settings delete global "$key" 2>/dev/null
done

settings put global window_animation_scale 1.0 2>/dev/null
settings put global transition_animation_scale 1.0 2>/dev/null
settings put global animator_duration_scale 1.0 2>/dev/null
rm -f /data/local/tmp/game_changer_state.txt 2>/dev/null
echo "[+] 120Hz Game Changer uninstalled and defaults restored."
