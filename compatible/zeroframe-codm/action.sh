#!/system/bin/sh
# ZeroFrame CODM - OmniShizuku Compatible Action

MODDIR="${0%/*}"
if [ -f "$MODDIR/service.sh" ]; then
    sh "$MODDIR/service.sh"
else
    echo "[!] service.sh not found in $MODDIR"
    exit 1
fi
