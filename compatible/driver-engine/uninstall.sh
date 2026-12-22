#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_driver_engine"
BACKUP_FILE="$STATE_DIR/backup.env"

if [ -f "$BACKUP_FILE" ]; then
    . "$BACKUP_FILE"
    setprop debug.gralloc.enable_fb_ubwc "$PROP_UBWC_EN" >/dev/null 2>&1 || true
    setprop debug.gralloc.gfx_ubwc_disable "$PROP_UBWC_DIS" >/dev/null 2>&1 || true
    setprop debug.gralloc.map_fb_memory "$PROP_MAP_FB" >/dev/null 2>&1 || true
    setprop debug.gralloc.disable_ahardware_buffer "$PROP_NO_AHB" >/dev/null 2>&1 || true
    if [ -z "$SET_UPD_ALL" ] || [ "$SET_UPD_ALL" = "null" ]; then
        settings delete global updatable_driver_all_apps >/dev/null 2>&1 || true
    else
        settings put global updatable_driver_all_apps "$SET_UPD_ALL" >/dev/null 2>&1 || true
    fi
    rm -f "$BACKUP_FILE" "$STATE_DIR/mode"
    rmdir "$STATE_DIR" 2>/dev/null || true
    echo "[Driver Engine] Original values restored."
else
    echo "[Driver Engine] No backup found; leaving current settings untouched."
fi
