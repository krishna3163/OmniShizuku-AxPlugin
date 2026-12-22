#!/system/bin/sh
# Read-only memory / vmstat / PSI / ZRAM metrics
echo "=== CoreShift Preload Metrics ==="
awk '
  $1=="MemTotal:" || $1=="MemAvailable:" || $1=="Cached:" ||
  $1=="Active(file):" || $1=="Inactive(file):" ||
  $1=="Dirty:" || $1=="Writeback:" || $1=="SwapCached:" {
    printf "%-20s : %s %s\n", $1, $2, $3
  }
' /proc/meminfo 2>/dev/null || true

if [ -r /proc/pressure/memory ]; then
  echo ""
  echo "Memory Pressure:"
  cat /proc/pressure/memory 2>/dev/null || true
fi

if [ -r /proc/pressure/io ]; then
  echo ""
  echo "I/O Pressure:"
  cat /proc/pressure/io 2>/dev/null || true
fi

if [ -r /proc/swaps ]; then
  echo ""
  echo "ZRAM / Swap:"
  awk 'NR>1 {print}' /proc/swaps 2>/dev/null || true
fi
