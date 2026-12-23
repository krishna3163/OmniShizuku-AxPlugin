#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_driver_engine"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

CURRENT="$(cat "$MODE_FILE" 2>/dev/null)"

restore_key() {
    ns="$1"; key="$2"; val="$3"
    if [ -z "$val" ] || [ "$val" = "null" ]; then
        settings delete "$ns" "$key" >/dev/null 2>&1 || true
    else
        settings put "$ns" "$key" "$val" >/dev/null 2>&1 || true
    fi
}

if [ "$CURRENT" = "on" ]; then
    if [ -f "$BACKUP_FILE" ]; then
        . "$BACKUP_FILE"
        setprop debug.gralloc.enable_fb_ubwc "$PROP_UBWC_EN" >/dev/null 2>&1 || true
        setprop debug.gralloc.gfx_ubwc_disable "$PROP_UBWC_DIS" >/dev/null 2>&1 || true
        setprop debug.gralloc.map_fb_memory "$PROP_MAP_FB" >/dev/null 2>&1 || true
        setprop debug.gralloc.disable_ahardware_buffer "$PROP_NO_AHB" >/dev/null 2>&1 || true
        restore_key global updatable_driver_all_apps "$SET_UPD_ALL"
    else
        settings delete global updatable_driver_all_apps >/dev/null 2>&1 || true
    fi
    echo "off" > "$MODE_FILE"
    echo "[Driver Engine] Restored default graphics driver & UBWC settings."
else
    setprop debug.gralloc.enable_fb_ubwc 1 >/dev/null 2>&1 || true
    setprop debug.gralloc.gfx_ubwc_disable 0 >/dev/null 2>&1 || true
    setprop debug.gralloc.map_fb_memory 0 >/dev/null 2>&1 || true
    setprop debug.gralloc.disable_ahardware_buffer 0 >/dev/null 2>&1 || true
    settings put global updatable_driver_all_apps 1 >/dev/null 2>&1 || true
    echo "on" > "$MODE_FILE"
    echo "[Driver Engine] Enabled safe UBWC + updatable driver preference."
fi

echo "--- Current Status ---"
echo "enable_fb_ubwc           : $(getprop debug.gralloc.enable_fb_ubwc)"
echo "gfx_ubwc_disable         : $(getprop debug.gralloc.gfx_ubwc_disable)"
echo "updatable_driver_all_apps: $(settings get global updatable_driver_all_apps 2>/dev/null)"
