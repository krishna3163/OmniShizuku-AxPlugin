#!/system/bin/sh

echo "🔄 Memulihkan konfigurasi sistem..."

# Reset property modul
setprop debug.kill_allocating_task 0

# Pulihkan global flags
settings put global always_finish_activities 0
settings put global activity_starts_logging_enabled 1

# Hapus semua override ActivityManager
settings delete global activity_manager_constants >/dev/null 2>&1
settings delete system activity_manager_constants >/dev/null 2>&1

# Bersihkan cache SystemUI
pm clear com.android.systemui >/dev/null 2>&1

# Opsional: bersihkan dalvik/art cache (butuh root)
rm -rf /data/dalvik-cache/*
rm -rf /cache/*

# Bersihkan logcat biar gampang pantau ulang
logcat -c

echo "✅ Setting sudah dikembalikan ke default."
echo "⚠️ Reboot penuh disarankan (power off → nyalakan lagi)."