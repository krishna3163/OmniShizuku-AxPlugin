#!/system/bin/sh
# CODM Booster Light (Compat) — cleaned from @Justicelight.
# Backs up and applies safe CODM game_overlay and animation/blur settings.

STATE_DIR="/data/local/tmp/codm_booster_light"
BACKUP_FILE="$STATE_DIR/backup.env"
PKG="com.garena.game.codm"
mkdir -p "$STATE_DIR" 2>/dev/null || true

if [ ! -f "$BACKUP_FILE" ]; then
  {
    echo "disable_window_blurs=$(settings get global disable_window_blurs 2>/dev/null)"
    echo "window_animation_scale=$(settings get global window_animation_scale 2>/dev/null)"
    echo "transition_animation_scale=$(settings get global transition_animation_scale 2>/dev/null)"
    echo "animator_duration_scale=$(settings get global animator_duration_scale 2>/dev/null)"
    echo "game_overlay=$(cmd device_config get game_overlay "$PKG" 2>/dev/null)"
  } > "$BACKUP_FILE" 2>/dev/null || true
fi

settings put global disable_window_blurs 1 2>/dev/null || true
settings put global window_animation_scale 0.5 2>/dev/null || true
settings put global transition_animation_scale 0.5 2>/dev/null || true
settings put global animator_duration_scale 0.5 2>/dev/null || true
cmd device_config put game_overlay "$PKG" "mode=2,downscaleFactor=0.85,fps=120" 2>/dev/null || true

echo "active" > "$STATE_DIR/mode" 2>/dev/null || true
cmd notification post -S bigtext -t 'CODM Booster Light' 'codm_light' 'Applied CODM game overlay (0.85x, 120 FPS) and 0.5x animations.' >/dev/null 2>&1 || true
