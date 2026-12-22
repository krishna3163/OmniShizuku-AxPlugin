#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_game_boost_lite"
BACKUP_FILE="$STATE_DIR/backup.env"

restore_anim() {
    key="$1"; val="$2"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings put global "$key" 1.0 >/dev/null 2>&1 || true
    else
        settings put global "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    restore_anim window_animation_scale "$WIN_ANIM"
    restore_anim transition_animation_scale "$TRN_ANIM"
    restore_anim animator_duration_scale "$ANI_ANIM"
fi
rm -rf "$STATE_DIR"
echo "[GameBoost Lite] Uninstalled and restored animation scales."
