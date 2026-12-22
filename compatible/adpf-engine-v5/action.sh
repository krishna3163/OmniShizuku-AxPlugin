#!/system/bin/sh
CUR="$(getprop debug.sf.enable_adpf_cpu_hint 2>/dev/null)"
if [ "$CUR" = "false" ]; then
    setprop debug.sf.enable_adpf_cpu_hint true 2>/dev/null
    echo "[+] ADPF CPU hint toggled ON (true)"
else
    setprop debug.sf.enable_adpf_cpu_hint false 2>/dev/null
    echo "[+] ADPF CPU hint toggled OFF (false)"
fi
