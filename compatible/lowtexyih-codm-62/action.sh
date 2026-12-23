#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_lowtexyih_62"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
PKG="com.garena.game.codm"
mkdir -p "$STATE_DIR"

restore_setting() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ "$(cat "$MODE_FILE" 2>/dev/null)" = "active" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        restore_setting global window_animation_scale "$WIN_ANIM"
        restore_setting global transition_animation_scale "$TRANS_ANIM"
        restore_setting global animator_duration_scale "$ANIM_DUR"
    fi
    if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
        cmd game mode standard "$PKG" >/dev/null 2>&1 || true
    fi
    echo "default" > "$MODE_FILE"
    echo "[LowTexYih CODM 6.2 Safe] Restored default animations and game mode."
else
    settings put global window_animation_scale 0.5 >/dev/null 2>&1 || true
    settings put global transition_animation_scale 0.5 >/dev/null 2>&1 || true
    settings put global animator_duration_scale 0.5 >/dev/null 2>&1 || true
    if pm list packages "$PKG" 2>/dev/null | grep -q "package:$PKG"; then
        cmd game mode performance "$PKG" >/dev/null 2>&1 || true
    fi
    echo "active" > "$MODE_FILE"
    echo "[LowTexYih CODM 6.2 Safe] Applied 0.5x animations and CODM performance hint."
fi
