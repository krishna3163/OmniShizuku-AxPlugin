#!/system/bin/sh
SHIZUKU_START="/storage/emulated/0/Android/data/moe.shizuku.privileged.api/start.sh"
if [ -f "$SHIZUKU_START" ]; then
  sh "$SHIZUKU_START"
  echo "[Shizuku Auto Start] Executed Shizuku start script."
else
  echo "[Shizuku Auto Start] Not found: $SHIZUKU_START"
  exit 1
fi
