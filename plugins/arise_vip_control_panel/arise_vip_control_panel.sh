#!/system/bin/sh

clear

echo "=================================================="
echo ""
echo " █████╗ ██████╗ ██╗███████╗███████╗"
echo "██╔══██╗██╔══██╗██║██╔════╝██╔════╝"
echo "███████║██████╔╝██║█████╗  █████╗  "
echo "██╔══██║██╔══██╗██║██╔══╝  ██╔══╝  "
echo "██║  ██║██║  ██║██║███████╗███████╗"
echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚══════╝╚══════╝"
echo ""
echo "        ✦ ARISE VIP ENGINE ✦"
echo "     PREMIUM CONTROL PANEL v1"
echo "=================================================="
echo ""
echo "        [ VIP PERFORMANCE MENU ]"
echo ""
echo "  1) VIP SMOOTH MODE"
echo "  2) VIP GAMING MODE (ULTRA)"
echo "  3) VIP BATTERY MODE"
echo "  4) VIP RESET SYSTEM"
echo "  0) EXIT PANEL"
echo ""
echo "=================================================="
echo -n "Select VIP option: "
read opt

if [ "$opt" = "1" ]; then

echo ""
echo "[ VIP ] Smooth Mode Loading..."

settings put global window_animation_scale 0.5
settings put global transition_animation_scale 0.5
settings put global animator_duration_scale 0.5
settings put global background_process_limit 2
settings put global auto_sync 0
sync
echo 3 > /proc/sys/vm/drop_caches 2>/dev/null

echo "[ VIP ] Smooth Profile Activated"

elif [ "$opt" = "2" ]; then

echo ""
echo "[ VIP ] Gaming Mode ULTRA Loading..."

settings put global window_animation_scale 0.3
settings put global transition_animation_scale 0.3
settings put global animator_duration_scale 0.3
settings put global background_process_limit 1
settings put global auto_sync 0
sync
echo 3 > /proc/sys/vm/drop_caches 2>/dev/null

echo "[ VIP ] ULTRA PERFORMANCE READY"

elif [ "$opt" = "3" ]; then

echo ""
echo "[ VIP ] Battery Mode Loading..."

settings put global window_animation_scale 1.0
settings put global transition_animation_scale 1.0
settings put global animator_duration_scale 1.0
settings put global background_process_limit 4

echo "[ VIP ] Power Saving Enabled"

elif [ "$opt" = "4" ]; then

echo ""
echo "[ VIP ] Resetting System..."

settings put global window_animation_scale 1.0
settings put global transition_animation_scale 1.0
settings put global animator_duration_scale 1.0
settings put global background_process_limit 4
settings put global auto_sync 1

echo "[ VIP ] System Restored"

else

echo ""
echo "[ VIP ] Exit Panel"

fi

echo ""
echo "=================================================="
echo "        ARISE VIP ENGINE SESSION END"
echo "=================================================="