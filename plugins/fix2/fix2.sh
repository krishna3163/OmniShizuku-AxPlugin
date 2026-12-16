#!/system/bin/sh

echo "🔄 Menjalankan UI Smooth Recovery..."

# Bersihkan cache SystemUI & Launcher (ganti sesuai paket launcher kamu)
pm clear com.android.systemui >/dev/null 2>&1
pm clear com.android.launcher3 >/dev/null 2>&1

# Reset skala animasi ke default (1x)
settings put global window_animation_scale 1.0
settings put global transition_animation_scale 1.0
settings put global animator_duration_scale 1.0

# Flush GPU driver cache (butuh root)
rm -rf /data/system/gpu/*

# Opsional: bersihkan logcat biar lebih mudah pantau ulang
logcat -c

echo "✅ Cache & animasi sudah dibersihkan."
echo "⚠️ Reboot penuh disarankan untuk hasil maksimal."