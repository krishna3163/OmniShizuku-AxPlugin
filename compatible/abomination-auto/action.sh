#!/system/bin/sh
# Non-interactive renderer/status check (replaces blocking getevent volume keys)
echo "=== AUTO EX/EF Status ==="
echo "Renderer (debug.hwui.renderer): $(getprop debug.hwui.renderer 2>/dev/null)"
echo "Compaction: $(device_config get activity_manager use_compaction 2>/dev/null)"
echo "Tip: Pass 'skiagl' or 'skiavk' as argument to switch renderer hint."

case "$1" in
    skiagl)
        setprop debug.hwui.renderer skiagl 2>/dev/null
        echo "[+] Requested debug.hwui.renderer=skiagl"
        ;;
    skiavk)
        setprop debug.hwui.renderer skiavk 2>/dev/null
        echo "[+] Requested debug.hwui.renderer=skiavk"
        ;;
esac
