#!/system/bin/sh
# ZeroFrame CODM - Safe Uninstall & Rollback

TARGET="com.garena.game.codm"
STATE_DIR="/data/local/tmp/zeroframe_codm"

# Restore saved values or safe defaults
WIN="1.0"; TRANS="1.0"; ANIM="1.0"
if [ -f "$STATE_DIR/orig_saved" ]; then
    . "$STATE_DIR/orig_saved"
    [ -n "$win" ] && [ "$win" != "null" ] && WIN="$win"
    [ -n "$trans" ] && [ "$trans" != "null" ] && TRANS="$trans"
    [ -n "$anim" ] && [ "$anim" != "null" ] && ANIM="$anim"
fi

settings put global window_animation_scale "$WIN" 2>/dev/null
settings put global transition_animation_scale "$TRANS" 2>/dev/null
settings put global animator_duration_scale "$ANIM" 2>/dev/null

settings delete system min_refresh_rate 2>/dev/null
settings delete system peak_refresh_rate 2>/dev/null
settings delete global peak_refresh_rate 2>/dev/null
settings delete global user_refresh_rate 2>/dev/null

cmd device_config delete game_overlay "$TARGET" 2>/dev/null
cmd power set-fixed-performance-mode-enabled false 2>/dev/null
dumpsys deviceidle whitelist "-$TARGET" >/dev/null 2>&1

rm -rf "$STATE_DIR" 2>/dev/null
echo "[+] ZeroFrame CODM uninstalled and settings restored (app data untouched)."
