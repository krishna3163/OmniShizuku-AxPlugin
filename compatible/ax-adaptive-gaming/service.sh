#!/system/bin/sh
# One-shot thermal-aware profile check (no infinite polling loop, no cache wipe)
TEMP=$(dumpsys thermalservice 2>/dev/null | grep -m1 'value=' | cut -d= -f2 | cut -d. -f1)
[ -z "$TEMP" ] && TEMP=35

if [ "$TEMP" -ge 45 ]; then
  MODE="SAVEPOWER"
  settings put global window_animation_scale 1 2>/dev/null
  settings put global transition_animation_scale 1 2>/dev/null
  settings put global animator_duration_scale 1 2>/dev/null
elif [ "$TEMP" -le 39 ]; then
  MODE="PERFORMANCE"
  settings put global window_animation_scale 0.5 2>/dev/null
  settings put global transition_animation_scale 0.5 2>/dev/null
  settings put global animator_duration_scale 0.5 2>/dev/null
else
  MODE="BALANCE"
  settings put global window_animation_scale 0.75 2>/dev/null
  settings put global transition_animation_scale 0.75 2>/dev/null
  settings put global animator_duration_scale 0.75 2>/dev/null
fi

echo "[AxAdaptiveGaming] Temp=${TEMP}C -> Mode=${MODE}"
