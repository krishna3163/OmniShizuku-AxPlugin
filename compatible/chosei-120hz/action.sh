#!/system/bin/sh
# 120Hz Game Changer (Xylo) - Safe Toggle/Apply Action (OmniShizuku Compat)

STATE_FILE="/data/local/tmp/game_changer_state.txt"
CURRENT="$(settings get system peak_refresh_rate 2>/dev/null)"

apply_gaming() {
    settings put system peak_refresh_rate 120 2>/dev/null
    settings put system min_refresh_rate 120 2>/dev/null
    settings put secure user_refresh_rate 120 2>/dev/null
    settings put global peak_refresh_rate 120 2>/dev/null
    settings put global min_refresh_rate 120 2>/dev/null
    settings put system POWER_SAVE_MODE_OPEN 0 2>/dev/null
    settings put global window_animation_scale 0.0 2>/dev/null
    settings put global transition_animation_scale 0.0 2>/dev/null
    settings put global animator_duration_scale 0.0 2>/dev/null
    echo "mode=game" > "$STATE_FILE" 2>/dev/null
    echo "[+] Gaming Mode (120Hz, animations off) applied."
}

apply_idle() {
    settings put system peak_refresh_rate 60 2>/dev/null
    settings put system min_refresh_rate 60 2>/dev/null
    settings put secure user_refresh_rate 60 2>/dev/null
    settings put global peak_refresh_rate 60 2>/dev/null
    settings put global min_refresh_rate 60 2>/dev/null
    settings put global window_animation_scale 1.0 2>/dev/null
    settings put global transition_animation_scale 1.0 2>/dev/null
    settings put global animator_duration_scale 1.0 2>/dev/null
    echo "mode=idle" > "$STATE_FILE" 2>/dev/null
    echo "[+] Idle Mode (60Hz, animations restored) applied."
}

if [ "$CURRENT" = "120" ]; then
    apply_idle
else
    apply_gaming
fi
