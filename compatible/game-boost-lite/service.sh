#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_game_boost_lite"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    cat << EOB > "$BACKUP_FILE"
WIN_ANIM=$(settings get global window_animation_scale 2>/dev/null)
TRN_ANIM=$(settings get global transition_animation_scale 2>/dev/null)
ANI_ANIM=$(settings get global animator_duration_scale 2>/dev/null)
EOB
fi

settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
echo "on" > "$MODE_FILE"
echo "[GameBoost Lite] 0.5x animation scales applied."
