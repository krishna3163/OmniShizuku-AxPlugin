#!/system/bin/sh

clear

echo "=============================================="
echo "          ARISE PERFORMANCE ENGINE           "
echo "=============================================="
echo ""
sleep 1

echo "[+] Applying gaming performance tweaks..."
sleep 1

echo "[+] Checking device compatibility..."
sleep 1

# Android version check
ANDROID_VER=$(getprop ro.build.version.release)

echo "[+] Detected Android Version: $ANDROID_VER"
sleep 1

# CPU info
CPU_MODEL=$(getprop ro.product.cpu.abi)
echo "[+] CPU Architecture: $CPU_MODEL"
sleep 1

echo ""

# Allow only Android 13–16
case "$ANDROID_VER" in
  13*|14*|15*|16*)
    echo "[✓] Device Supported"
    ;;
  *)
    echo "[X] Unsupported Android Version"
    echo "[!] Supported only: Android 13 - 16"
    exit 1
    ;;
esac

echo ""
sleep 1

# ==============================
# REAL SAFE PERFORMANCE TWEAKS
# ==============================

echo "[+] Optimizing system animations..."
settings put global window_animation_scale 0.5
settings put global transition_animation_scale 0.5
settings put global animator_duration_scale 0.5
sleep 1

echo "[+] Improving touch responsiveness..."
settings put system pointer_speed 7
sleep 1

echo "[+] Enabling performance profile..."
cmd power set-fixed-performance-mode-enabled true > /dev/null 2>&1
sleep 1

echo "[+] Reducing background load..."
am kill-all
sleep 1

echo "[+] Optimizing app performance..."
cmd package compile -m speed-profile com.garena.game.codm > /dev/null 2>&1
cmd package compile -m speed-profile com.mobile.legends > /dev/null 2>&1
sleep 1

echo "[+] Setting game priority mode..."
cmd game set --mode 2 com.garena.game.codm > /dev/null 2>&1
cmd game set --mode 2 com.mobile.legends > /dev/null 2>&1
sleep 1

echo "[+] Whitelisting game from battery optimization..."
dumpsys deviceidle whitelist +com.garena.game.codm > /dev/null 2>&1
dumpsys deviceidle whitelist +com.mobile.legends > /dev/null 2>&1
sleep 1

echo ""
echo "=============================================="
echo "        ARISE PERFORMANCE ACTIVE             "
echo "=============================================="
echo " STATUS : REAL GAMING OPTIMIZATION ON       "
echo " MODE   : STABLE PERFORMANCE BOOST          "
echo "=============================================="
echo ""

echo "[✓] All performance tweaks applied"
echo ""
echo "NOTE:"
echo "- Optimized for Android 13–16 only"
echo "- Improves stability, touch response, and smoothness"
echo ""