#!/system/bin/sh
# -----------------------------------------------
#  LIGHT✅)
#made by light 
#CREATED BY LIGHT
# -------------------------------------------
#DEVICES DETECTION 
echo ""
echo" NO ROOT✔️"
echo "[+] DEVICE DETECTION"
echo "• Model: $(getprop ro.product.model)"
echo "• Android: $(getprop ro.build.version.release)"
echo "• API: $(getprop ro.build.version.sdk)"
echo ""

# ==============================
#    ✅ 0.7 dowscale fix lag smoke✅
# ==============================
cmd game set --mode 2 --downscale 0.7 com.garena.game.codm
cmd device_config put game_overlay com.garena.game.codm mode=2,fps=120,
echo -e "${GREEN}[✅]  0.5 dowscale${NC}"
sleep 0.5

# ==============================
#         ✅ force 120 fps✅
# ==============================
settings put system peak_refresh_rate 120
settings put system user_refresh_rate 120
settings put system min_refresh_rate 1
settings put system thermal_limit_refresh_rate 120
echo -e "${GREEN}[✅]  FORCE 120 FPS IF SUPPORTED${NC}"
sleep 0.5

# ==============================
#         ⚡ fast response ⚡
# ==============================
settings put global animator_duration_scale 0.55
settings put global transition_animation_scale 0.55
settings put global window_animation_scale 0.55
echo -e "${GREEN}[✅]  FAST RESPONSE${NC}"
sleep 0.5

# ==============================
#        📓this sh made by light📓
# ==============================
settings put system persist.sys.scrollingcache 5
settings put system af.resampler.quality 255
settings put system persist.af.resampler.quality 255
echo -e "${GREEN}[✅]  LIGHT SIGMA${NC}"
sleep 0.5

# ==============================
#          ☑️smooth touch ☑️
# ==============================
settings put system touch.size.isSummed 0
settings put system pointer_speed 7
echo -e "${GREEN}[✅]  FAST TOUCH${NC}"
sleep 0.5

# ==============================
#         🟣 force skiagl🟣
# ==============================
setprop debug.qsg_renderer 1
setprop debug.sf.latch_unsignaled 1
setprop debug.sf.disable_backpressure 1
setprop debug.sf.early_phase_offset_ns 500000
setprop debug.sf.early_app_phase_offset_ns 500000
setprop debug.sf.early_gl_app_phase_offset_ns 500000
setprop debug.sf.early_gl_phase_offset_ns 500000
echo -e "${GREEN}[✅]  FORCE SKIAGL RENDER${NC}"
sleep 0.5

# ==============================
#        📓fix smoker lag📓
# ==============================
setprop debug.hwui.renderer skiagl
setprop debug.renderengine.backend skiagl
echo -e "${GREEN}[✅]  fix smoker lag${NC}"
sleep 0.5

# ==============================
#         ✅ optimize cpu ✅
# ==============================
setprop persist.sys.composition.type gpu
setprop debug.sf.latch_unsignaled 1
echo -e "${GREEN}[✅]  optimize cpu${NC}"
sleep 0.5
# ==============================
#        📓 disabled HW overlays📓
# ==============================
service call SurfaceFlinger 1008 i32 1 > /dev/null 2>&1
echo -e "${GREEN}[✅]  disable hw overlay${NC}"
sleep 0.5

# ==============================
#        📓speed compile📓
# ==============================
cmd package compile -m speed com.garena.game.codm > /dev/null 2>&1
cmd package compile -m speed com.garena.game.codm > /dev/null 2>&1
cmd package compile -m speed com.zhiliaoapp.musically > /dev/null 2>&1
cmd game mode performance com.garena.game.codm 
cmd thermalservice override-status 0
echo -e "${GREEN}[✅]  speed compile${NC}"
sleep 0.5

echo"all done thanks for supporting my ch❤️‍🩹"

cmd notification post -S bigtext -t "light⚡ ACTIVE" light "LIGHT📓⚡ ACTIVE"