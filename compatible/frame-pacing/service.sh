#!/system/bin/sh

STATE_DIR="/data/local/tmp/omni_frame_pacing"
BACKUP_FILE="$STATE_DIR/backup.env"
mkdir -p "$STATE_DIR"

# Safe SurfaceFlinger & HWUI properties managed by this plugin
MANAGED_PROPS="
debug.sf.use_phase_offsets_as_durations
debug.sf.disable_backpressure
debug.sf.latch_unsignaled
debug.sf.phase_offset_threshold_for_next_vsync_ns
debug.sf.early.app.duration
debug.sf.late.app.duration
debug.sf.high_fps.early.app.duration
debug.sf.high_fps.late.app.duration
debug.sf.early.sf.duration
debug.sf.late.sf.duration
debug.sf.high_fps.early.sf.duration
debug.sf.high_fps.late.sf.duration
debug.hwui.use_buffer_age
debug.hwui.skip_empty_damage
debug.hwui.use_partial_updates
debug.hwui.disable_vsync
"

# Targeted backup of original values (recorded once before first apply)
if [ ! -f "$BACKUP_FILE" ]; then
    : > "$BACKUP_FILE"
    for p in $MANAGED_PROPS; do
        v="$(getprop "$p" 2>/dev/null)"
        echo "${p}=${v}" >> "$BACKUP_FILE"
    done
fi

# Detect active display peak refresh rate safely (bounded 60–240 Hz)
FPSI="$(dumpsys display 2>/dev/null | grep -Eo 'refreshRate=[0-9]+(\.[0-9]+)?' | cut -d= -f2 | sort -nr | head -n1)"
[ -z "$FPSI" ] && FPSI=60
FPSI="${FPSI%.*}"
case "$FPSI" in
    ''|*[!0-9]*) FPSI=60 ;;
esac
[ "$FPSI" -lt 60 ] && FPSI=60
[ "$FPSI" -gt 240 ] && FPSI=240

FRAME_NS=$((1000000000 / FPSI))

case "$FPSI" in
    165|170|180) EA=60; LA=82; ES=30; LS=52 ;;
    144|150)     EA=59; LA=80; ES=31; LS=53 ;;
    120|125)     EA=58; LA=78; ES=32; LS=54 ;;
    90|96)       EA=60; LA=76; ES=33; LS=55 ;;
    *)           EA=62; LA=74; ES=34; LS=56 ;;
esac

EARLY_APP=$((FRAME_NS * EA / 100))
LATE_APP=$((FRAME_NS * LA / 100))
EARLY_SF=$((FRAME_NS * ES / 100))
LATE_SF=$((FRAME_NS * LS / 100))
THRESHOLD_NS=$((FRAME_NS / 4))

apply_prop() {
    setprop "$1" "$2" >/dev/null 2>&1 || true
}

apply_prop debug.sf.use_phase_offsets_as_durations 1
apply_prop debug.sf.disable_backpressure 0
apply_prop debug.sf.latch_unsignaled 1
apply_prop debug.sf.phase_offset_threshold_for_next_vsync_ns "$THRESHOLD_NS"

apply_prop debug.sf.early.app.duration "$EARLY_APP"
apply_prop debug.sf.late.app.duration "$LATE_APP"
apply_prop debug.sf.high_fps.early.app.duration "$EARLY_APP"
apply_prop debug.sf.high_fps.late.app.duration "$LATE_APP"

apply_prop debug.sf.early.sf.duration "$EARLY_SF"
apply_prop debug.sf.late.sf.duration "$LATE_SF"
apply_prop debug.sf.high_fps.early.sf.duration "$EARLY_SF"
apply_prop debug.sf.high_fps.late.sf.duration "$LATE_SF"

apply_prop debug.hwui.use_buffer_age 1
apply_prop debug.hwui.skip_empty_damage 1
apply_prop debug.hwui.use_partial_updates 1
apply_prop debug.hwui.disable_vsync 0

echo "[FramePacing] Applied safe durations for ${FPSI}Hz (frame=${FRAME_NS}ns)."
