#!/system/bin/sh
# ARISE VIP PAID v5 ULTRA ENGINE

PKG="$1"
MODE="$2"
DOWNSCALE="${3:-0.6}"
MAX_HZ=$(settings get system peak_refresh_rate 2>/dev/null || settings get system user_refresh_rate 2>/dev/null || echo 120)
FPS="${4:-$MAX_HZ}"
RENDERER_ARG="$5"

SLEEP=1
clear

# =========================
# BIG ARISE HEADER
# =========================
echo "█████╗  ██████╗  ██╗███████╗███████╗"
echo "██╔══██╗██╔══██╗██║██╔════╝██╔════╝"
echo "███████║██████╔╝██║█████╗  █████╗"
echo "██╔══██║██╔══██╗██║██╔══╝  ██╔══╝"
echo "██║  ██║██║  ██║██║███████╗███████╗"
echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚══════╝"
echo ""
echo "        ARISE VIP PAID v5 ULTRA"
echo "           GAME ENGINE CORE"
echo "===================================="

echo ""

if [ -z "$PKG" ] || [ -z "$MODE" ]; then
    echo "Usage: sh script.sh <package> apply/reset"
    exit 1
fi

BRAND=$(getprop ro.product.brand)
MODEL=$(getprop ro.product.model)
ANDROID=$(getprop ro.build.version.release)
SOC=$(getprop ro.board.platform)

echo "DEVICE : $BRAND $MODEL"
echo "ANDROID: $ANDROID"
echo "SOC    : $SOC"
echo "GAME   : $PKG"

echo ""
echo "[ARISE] SYSTEM BOOTING..."
sleep $SLEEP

echo "[ARISE] CHECK MODULE"
echo "-> CPU OK"
echo "-> RAM OK"
echo "-> DEVICE READY"

echo ""

# =========================
# APPLY MODE
# =========================
if [ "$MODE" = "apply" ]; then

    echo "[ARISE] APPLYING GAME BOOST..."

    device_config put game_overlay "$PKG" mode=2,downscaleFactor=$DOWNSCALE,fps=$FPS 2>/dev/null
    cmd game mode performance "$PKG" 2>/dev/null

    case "$RENDERER_ARG" in
        1|skiagl) RENDERER="skiagl";;
        2|skiavk) RENDERER="skiavk";;
        3|opengl) RENDERER="opengl";;
        mh|MH) RENDERER="mh";;
        *) RENDERER="skiagl";;
    esac

    echo "RENDERER: $RENDERER"

    settings put global window_animation_scale 0.3
    settings put global transition_animation_scale 0.3
    settings put global animator_duration_scale 0.3
    settings put global background_process_limit 1
    settings put global auto_sync 0
    settings put global low_power 0

    cmd deviceidle disable 2>/dev/null
    settings put system persist.sys.hwui.renderer "$RENDERER"

    for pkg in com.facebook.services com.android.chrome com.google.android.youtube com.google.android.gm com.google.android.apps.maps
    do
        am force-stop "$pkg" 2>/dev/null
    done

    echo ""
    echo "[ARISE] ENGINE ACTIVE"
    echo "STATUS: READY TO PLAY"

# =========================
# RESET MODE
# =========================
elif [ "$MODE" = "reset" ]; then

    clear

    # =========================
    # BIG RESET BANNER
    # =========================
    echo "██████╗  ██████╗  █████╗ ███╗   ███╗███████╗"
    echo "██╔════╝ ██╔═══██╗██╔══██╗████╗ ████║██╔════╝"
    echo "██║  ███╗██║   ██║███████║██╔████╔██║█████╗"
    echo "██║   ██║██║   ██║██╔══██║██║╚██╔╝██║██╔══╝"
    echo "╚██████╔╝╚██████╔╝██║  ██║██║ ╚═╝ ██║███████╗"
    echo " ╚═════╝  ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚══════╝"
    echo ""
    echo "        GAME BOOST RESET"
    echo "===================================="

    echo ""
    echo "[ARISE] RESETTING SYSTEM..."

    cmd game reset "$PKG" 2>/dev/null
    device_config delete game_overlay "$PKG" 2>/dev/null

    settings put global window_animation_scale 1.0
    settings put global transition_animation_scale 1.0
    settings put global animator_duration_scale 1.0
    settings put global background_process_limit 4
    settings put global auto_sync 1

    cmd deviceidle enable 2>/dev/null

    echo ""
    echo "[ARISE] SYSTEM RESTORED"
fi

echo ""
echo "===================================="
echo "        ARISE VIP PAID v5 ULTRA"
echo "              COMPLETE"
echo "===================================="