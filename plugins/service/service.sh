#!/system/bin/sh

# ==============================
# ARISE PERFORMANCE SERVICES
# ==============================

echo "[ARISE] Starting performance services..."

# ---------- REFRESH RATE (SUPPORTED ONLY) ----------
settings put system peak_refresh_rate 120
settings put system min_refresh_rate 60

settings put global user_refresh_rate 120
settings put system user_refresh_rate 120

# ---------- ANIMATION SMOOTHNESS ----------
settings put global window_animation_scale 0.5
settings put global transition_animation_scale 0.5
settings put global animator_duration_scale 0.5

# ---------- TOUCH RESPONSE ----------
settings put system pointer_speed 7

# ---------- GAME PERFORMANCE PRIORITY ----------
cmd game set --mode 2 com.garena.game.codm > /dev/null 2>&1
cmd game set --mode 2 com.mobile.legends > /dev/null 2>&1

# ---------- BATTERY OPTIMIZATION (SAFE WHITELIST) ----------
dumpsys deviceidle whitelist +com.garena.game.codm > /dev/null 2>&1
dumpsys deviceidle whitelist +com.mobile.legends > /dev/null 2>&1

# ---------- BACKGROUND CLEANUP ----------
am kill-all > /dev/null 2>&1

# ---------- PERFORMANCE PROFILE (IF SUPPORTED) ----------
cmd power set-fixed-performance-mode-enabled true > /dev/null 2>&1

echo "[ARISE] Performance services applied successfully"