#!/system/bin/sh
SHIZUKU_START="/storage/emulated/0/Android/data/moe.shizuku.privileged.api/start.sh"
sleep 5
if [ -f "$SHIZUKU_START" ]; then
  sh "$SHIZUKU_START" >/dev/null 2>&1 || true
  cmd notification post -S bigtext -t 'Shizuku Auto Start' 'shizuku_auto' 'Shizuku start script executed.' >/dev/null 2>&1 || true
fi
