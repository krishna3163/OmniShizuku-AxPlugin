#!/system/bin/sh
# ZeroFrame CODM - OmniShizuku Compatible Service

TARGET="com.garena.game.codm"
STATE_DIR="/data/local/tmp/zeroframe_codm"
mkdir -p "$STATE_DIR" 2>/dev/null

# Save original animation scales once before overriding
if [ ! -f "$STATE_DIR/orig_saved" ]; then
    echo "win=$(settings get global window_animation_scale 2>/dev/null)" > "$STATE_DIR/orig_saved"
    echo "trans=$(settings get global transition_animation_scale 2>/dev/null)" >> "$STATE_DIR/orig_saved"
    echo "anim=$(settings get global animator_duration_scale 2>/dev/null)" >> "$STATE_DIR/orig_saved"
    echo "min_rr=$(settings get system min_refresh_rate 2>/dev/null)" >> "$STATE_DIR/orig_saved"
    echo "peak_rr=$(settings get system peak_refresh_rate 2>/dev/null)" >> "$STATE_DIR/orig_saved"
fi

echo "[*] Applying CODM performance settings..."

# Refresh rate (only if supported by system)
settings put system min_refresh_rate 120 2>/dev/null
settings put system peak_refresh_rate 120 2>/dev/null
settings put global peak_refresh_rate 120 2>/dev/null
settings put global user_refresh_rate 120 2>/dev/null

# Game overlay (valid package name required)
if pm path "$TARGET" >/dev/null 2>&1; then
    cmd device_config put game_overlay "$TARGET" "mode=2,fps=120,downscaleFactor=0.8" 2>/dev/null
    dumpsys deviceidle whitelist "+$TARGET" >/dev/null 2>&1
    echo "[+] Configured game overlay & Doze whitelist for $TARGET"
else
    echo "[!] $TARGET not installed; skipped game_overlay"
fi

# Power & touch responsiveness
cmd power set-fixed-performance-mode-enabled true 2>/dev/null
settings put secure long_press_timeout 250 2>/dev/null
settings put secure multi_press_timeout 250 2>/dev/null
settings put secure tap_duration_threshold 0.0 2>/dev/null
settings put secure touch_blocking_period 0.0 2>/dev/null

# Valid debug props (non-fatal under Shizuku/ADB)
setprop debug.refresh_rate.min_fps 120 2>/dev/null
setprop debug.hwc.force_gpu_vsync 1 2>/dev/null

# Disable window animations for lower overhead
settings put global window_animation_scale 0.0 2>/dev/null
settings put global transition_animation_scale 0.0 2>/dev/null
settings put global animator_duration_scale 0.0 2>/dev/null

echo "[+] ZeroFrame CODM applied safely."
