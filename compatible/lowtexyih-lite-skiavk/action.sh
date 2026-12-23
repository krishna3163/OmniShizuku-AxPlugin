#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_lowtexyih_skiavk"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
GAMES="com.garena.game.codm com.mobile.legends com.netease.newspike"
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
        setprop debug.hwui.renderer "$HWUI_RENDERER" >/dev/null 2>&1 || true
        setprop debug.renderengine.backend "$RENDER_BACKEND" >/dev/null 2>&1 || true
        restore_setting global low_power "$LOW_POWER"
    fi
    for pkg in $GAMES; do
        if pm list packages "$pkg" 2>/dev/null | grep -q "package:$pkg"; then
            cmd game mode standard "$pkg" >/dev/null 2>&1 || true
            cmd device_config delete game_overlay "$pkg" >/dev/null 2>&1 || true
        fi
    done
    echo "default" > "$MODE_FILE"
    echo "[LowTexYih Lite SkiaVK Safe] Restored default settings."
else
    setprop debug.hwui.renderer vulkan >/dev/null 2>&1 || true
    setprop debug.renderengine.backend skiavkthreaded >/dev/null 2>&1 || true
    settings put global low_power 0 >/dev/null 2>&1 || true
    for pkg in $GAMES; do
        if pm list packages "$pkg" 2>/dev/null | grep -q "package:$pkg"; then
            cmd game mode performance "$pkg" >/dev/null 2>&1 || true
            cmd device_config put game_overlay "$pkg" mode=2,downscaleFactor=0.8,useAngle=false,loadingBoost=1 >/dev/null 2>&1 || true
        fi
    done
    echo "active" > "$MODE_FILE"
    echo "[LowTexYih Lite SkiaVK Safe] Applied SkiaVK hint and 0.8x game overlay."
fi
