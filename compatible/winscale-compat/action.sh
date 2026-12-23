#!/system/bin/sh
# Cycle display scale: 100% (reset) -> 85% -> 75% -> 100% (reset).

STATE_DIR="/data/local/tmp/winscale_compat"
mkdir -p "$STATE_DIR" 2>/dev/null || true
CUR=$(cat "$STATE_DIR/scale" 2>/dev/null || echo "100")

case "$CUR" in
  100) NEXT=85 ;;
  85)  NEXT=75 ;;
  *)   NEXT=100 ;;
esac

if [ "$NEXT" = "100" ]; then
  wm size reset 2>/dev/null || true
  wm density reset 2>/dev/null || true
  echo "100" > "$STATE_DIR/scale"
  echo "[Winscale] Reset display to physical size and density (100%)."
  exit 0
fi

RES=$(wm size 2>/dev/null | grep "Physical size" | awk -F'[: x]+' '{print $3" "$4}')
WIDTH=$(echo "$RES" | awk '{print $1}')
HEIGHT=$(echo "$RES" | awk '{print $2}')
DPI=$(wm density 2>/dev/null | grep "Physical density" | awk '{print $3}')

if [ -z "$WIDTH" ] || [ -z "$HEIGHT" ] || [ -z "$DPI" ] || [ "$WIDTH" -eq 0 ] 2>/dev/null; then
  echo "[Winscale] Error: could not read physical display size/density."
  exit 1
fi

NEW_W=$(( ((WIDTH * NEXT / 100 + 7) / 8) * 8 ))
NEW_H=$(( ((HEIGHT * NEXT / 100 + 7) / 8) * 8 ))
NEW_D=$(( ((DPI * NEXT / 100 + 7) / 8) * 8 ))

if [ "$NEW_W" -le 0 ] || [ "$NEW_H" -le 0 ] || [ "$NEW_D" -le 0 ]; then
  echo "[Winscale] Error: invalid computed dimensions."
  exit 1
fi

wm size "${NEW_W}x${NEW_H}" 2>/dev/null || true
wm density "$NEW_D" 2>/dev/null || true
echo "$NEXT" > "$STATE_DIR/scale"
echo "[Winscale] Applied ${NEXT}% scale: ${NEW_W}x${NEW_H} @ ${NEW_D} dpi."
