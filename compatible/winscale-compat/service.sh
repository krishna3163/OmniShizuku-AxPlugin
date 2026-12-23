#!/system/bin/sh
# Winscale Display Scaler (Compat) — Apache-2.0 by Dcx400, cleaned for OmniShizuku.
# Restores physical display resolution/density by default on service start.

STATE_DIR="/data/local/tmp/winscale_compat"
mkdir -p "$STATE_DIR" 2>/dev/null || true
if [ ! -f "$STATE_DIR/scale" ]; then
  echo "100" > "$STATE_DIR/scale" 2>/dev/null || true
fi
