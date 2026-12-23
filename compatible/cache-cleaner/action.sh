#!/system/bin/sh
echo "=== Safe Cache Cleaner Started ==="
echo "- Running sm fstrim..."
sm fstrim >/dev/null 2>&1 || true
echo "- Running ART cleanup..."
cmd package art cleanup >/dev/null 2>&1 || true
echo "- Trimming Package Manager caches..."
pm trim-caches 1024G >/dev/null 2>&1 || true
sync
echo "=== Safe cleanup completed (no app data or system state wiped) ==="
