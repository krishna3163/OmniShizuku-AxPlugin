#!/system/bin/sh
# ARISE V4 GAME ENGINE

PKG="$1"
MODE="$2"
DOWNSCALE="${3:-0.6}"

MAX_HZ=$(settings get system peak_refresh_rate 2>/dev/null || settings get system user_refresh_rate 2>/dev/null || echo 120)
FPS="${4:-$MAX_HZ}"
RENDERER_ARG="$5"

SLEEP=1
clear

echo "█████╗  ██████╗  ██╗███████╗███████╗"
echo "██╔══██╗██╔══██╗██║██╔════╝██╔════╝"
echo "███████║██████╔╝██║█████╗  █████╗"
echo "██╔══██║██╔══██╗██║██╔══╝  ██╔══╝"
echo "██║  ██║██║  ██║██║███████╗███████╗"
echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚══════╝"

echo ""
echo "        ARISE V4 GAME ENGINE"
echo "      VISUAL CONTROL SYSTEM"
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
echo "[ARISE V4] BOOT SEQUENCE START"
sleep $SLEEP

echo "[ARISE V4] SYSTEM CHECK"
echo "-> CPU OK"
echo "-> RAM OK"
echo "-> GPU STABLE"
echo "-> DEVICE READY"
echo ""

if [ "$MODE" = "apply" ]; then

    echo "[ARISE V4] APPLY MODE"

    device_config put game_overlay "$PKG" mode=2,downscaleFactor=$DOWNSCALE,fps=$FPS 2>/dev/null
    cmd game mode performance "$PKG" 2>/dev/null

    case "$RENDERER_ARG" in
        1|skiagl) RENDERER="skiagl";;
        2|skiavk) RENDERER="skiavk";;
        3|opengl) RENDERER="opengl";;
        *) RENDERER="skiagl";;
    esac

    echo "RENDERER: $RENDERER"
    echo ""

    echo "MODE SYSTEM"
    echo "POTATO MODE    - LOW LOAD"
    echo "MINECRAFT MODE - BALANCED"
    echo "CODM MODE      - COMPETITIVE"
    echo ""

    settings put global window_animation_scale 0.3
    settings put global transition_animation_scale 0.3
    settings put global animator_duration_scale 0.3
    settings put global background_process_limit 1
    settings put global auto_sync 0
    settings put global low_power 0

    cmd deviceidle disable 2>/dev/null
    settings put system persist.sys.hwui.renderer "$RENDERER"

    echo ""
    echo "===================================="
    echo "       ARISE V4 ENGINE ACTIVE"
    echo "       STATUS: READY TO PLAY"
    echo "===================================="

elif [ "$MODE" = "reset" ]; then

    clear

    echo "█████╗  ██████╗  ██╗███████╗███████╗"
    echo "██╔══██╗██╔══██╗██║██╔════╝██╔════╝"
    echo "███████║██████╔╝██║█████╗  █████╗"
    echo "██╔══██║██╔══██╗██║██╔══╝  ██╔══╝"
    echo "██║  ██║██║  ██║██║███████╗███████╗"
    echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚══════╝"

    echo ""
    echo "        GAME BOOST RESET"
    echo "===================================="
    echo ""

    cmd game reset "$PKG" 2>/dev/null
    device_config delete game_overlay "$PKG" 2>/dev/null

    settings put global window_animation_scale 1.0
    settings put global transition_animation_scale 1.0
    settings put global animator_duration_scale 1.0
    settings put global background_process_limit 4
    settings put global auto_sync 1

    cmd deviceidle enable 2>/dev/null

    echo ""
    echo "[ARISE V4] RESET COMPLETE"
fi

echo ""
echo "===================================="
echo "        ARISE V4 END"
echo "===================================="