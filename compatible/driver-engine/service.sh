#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_driver_engine"
BACKUP_FILE="$STATE_DIR/backup.env"
MODE_FILE="$STATE_DIR/mode"
mkdir -p "$STATE_DIR"

# Record original values once before first modification
if [ ! -f "$BACKUP_FILE" ]; then
    cat << EOB > "$BACKUP_FILE"
PROP_UBWC_EN=$(getprop debug.gralloc.enable_fb_ubwc 2>/dev/null)
PROP_UBWC_DIS=$(getprop debug.gralloc.gfx_ubwc_disable 2>/dev/null)
PROP_MAP_FB=$(getprop debug.gralloc.map_fb_memory 2>/dev/null)
PROP_NO_AHB=$(getprop debug.gralloc.disable_ahardware_buffer 2>/dev/null)
SET_UPD_ALL=$(settings get global updatable_driver_all_apps 2>/dev/null)
EOB
fi

apply_on() {
    setprop debug.gralloc.enable_fb_ubwc 1 >/dev/null 2>&1 || true
    setprop debug.gralloc.gfx_ubwc_disable 0 >/dev/null 2>&1 || true
    setprop debug.gralloc.map_fb_memory 0 >/dev/null 2>&1 || true
    setprop debug.gralloc.disable_ahardware_buffer 0 >/dev/null 2>&1 || true
    settings put global updatable_driver_all_apps 1 >/dev/null 2>&1 || true
    echo "on" > "$MODE_FILE"
    echo "[Driver Engine] Safe UBWC + updatable driver preference ENABLED."
}

apply_on
