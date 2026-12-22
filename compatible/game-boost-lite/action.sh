#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_game_boost_lite"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

restore_anim() {
    key="$1"; val="$2"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings put global "$key" 1.0 >/dev/null 2>&1 || true
    else
        settings put global "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "on" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        restore_anim window_animation_scale "$WIN_ANIM"
        restore_anim transition_animation_scale "$TRN_ANIM"
        restore_anim animator_duration_scale "$ANI_ANIM"
    else
        restore_anim window_animation_scale 1.0
        restore_anim transition_animation_scale 1.0
        restore_anim animator_duration_scale 1.0
    fi
    echo "off" > "$MODE_FILE"
    echo "[GameBoost Lite] Restored original animation scales."
else
    settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
    settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
    settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
    echo "on" > "$MODE_FILE"
    echo "[GameBoost Lite] Enabled 0.5x animation scales."
fi
