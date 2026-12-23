#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_lowtexyih_skiavk"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
GAMES="com.garena.game.codm com.mobile.legends com.netease.newspike"
mkdir -p "$STATE_DIR"

if [ ! -f "$BACKUP_FILE" ]; then
    {
        echo "HWUI_RENDERER=$(getprop debug.hwui.renderer 2>/dev/null)"
        echo "RENDER_BACKEND=$(getprop debug.renderengine.backend 2>/dev/null)"
        echo "LOW_POWER=$(settings get global low_power 2>/dev/null)"
    } > "$BACKUP_FILE"
fi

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
