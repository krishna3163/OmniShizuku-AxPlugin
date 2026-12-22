#!/system/bin/sh
echo "[App Eraser] Scanning common preinstalled bloatware candidates (read-only)..."
for pkg in \
  com.miui.analytics \
  com.miui.msa.global \
  com.miui.daemon \
  com.xiaomi.mipicks \
  com.facebook.services \
  com.facebook.appmanager \
  com.facebook.system; do
  if pm list packages --user 0 2>/dev/null | grep -qx "package:$pkg"; then
    echo "  [FOUND] $pkg"
  fi
done
echo "[App Eraser] Scan complete. Nothing was disabled or uninstalled."
