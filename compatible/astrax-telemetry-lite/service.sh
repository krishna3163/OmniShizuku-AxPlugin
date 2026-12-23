#!/system/bin/sh
MODDIR=${0%/*}
FLAG="$MODDIR/.disabled"
[ -f "$FLAG" ] && exit 0

for key in \
  adservice_system_service_enabled \
  cobalt_logging_enabled \
  enable_logged_topic \
  adservice_error_logging_enabled \
  measurement_enable_app_package_name_logging \
  measurement_enable_source_debug_report \
  fledge_app_package_name_logging; do
  device_config put adservices "$key" false 2>/dev/null
done

for key in \
  metrics.reporting-mods \
  metrics.reporting-mods-server \
  metrics.reporting-num-mods \
  metrics.reporting-num-mods-server; do
  device_config put runtime_native "$key" 0 2>/dev/null
done

for key in \
  fgs_start_allowed_log_sample_rate \
  fgs_start_denied_log_sample_rate \
  fgs_atom_sample_rate \
  compact_statsd_sample_rate \
  freeze_statsd_sample_rate; do
  device_config put activity_manager "$key" 0 2>/dev/null
done

echo "[Astrax] Safe telemetry logging reductions applied."
