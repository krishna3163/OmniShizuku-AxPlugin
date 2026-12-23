#!/system/bin/sh
MODDIR=${0%/*}
TARGET=90
[ -f "$MODDIR/.fps_target" ] && TARGET=$(cat "$MODDIR/.fps_target")

case "$TARGET" in
  60|90|120) ;;
  *) TARGET=90 ;;
esac

settings put system peak_refresh_rate "$TARGET" 2>/dev/null
settings put system user_refresh_rate "$TARGET" 2>/dev/null
settings put system min_refresh_rate 60 2>/dev/null
echo "[BR-FPS] Refresh rate target set to ${TARGET}Hz."
