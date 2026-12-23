#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_lowtexyih_62"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
PKG="com.garena.game.codm"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "WIN_ANIM=$(settings get global window_animation_scale 2>/dev/null)"
        echo "TRANS_ANIM=$(settings get global transition_animation_scale 2>/dev/null)"
        echo "ANIM_DUR=$(settings get global animator_duration_scale 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true

if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
    cmd game mode performance "$PKG" >/dev/null 2>&1 || true
fi

echo "active" > "$MODE_FILE"
echo "[LowTexYih CODM 6.2 Safe] Applied 0.5x animations and CODM performance hint."
