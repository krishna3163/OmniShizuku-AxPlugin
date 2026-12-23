#!/system/bin/sh
CUR=$(getprop debug.hwui.renderer 2>/dev/null)
if [ "$CUR" = "skiavk" ]; then
  setprop debug.hwui.renderer skiagl 2>/dev/null
  echo "[AnySkia] Switched renderer: skiavk -> skiagl"
else
  setprop debug.hwui.renderer skiavk 2>/dev/null
  echo "[AnySkia] Switched renderer: ${CUR:-default} -> skiavk"
fi
