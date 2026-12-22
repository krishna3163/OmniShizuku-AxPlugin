#!/system/bin/sh
# ClynkxImmune (Safe Telemetry-Lite) - OmniShizuku / Shizuku compatible
STATE_DIR="/data/local/tmp/clynkx_immune"
BACKUP="$STATE_DIR/dc.bak"
mkdir -p "$STATE_DIR"

save_dc() {
  ns="$1"
  key="$2"
  if [ ! -f "$BACKUP" ] || ! grep -q "^${ns}/${key}=" "$BACKUP" 2>/dev/null; then
    val="$(cmd device_config get "$ns" "$key" 2>/dev/null)"
    echo "${ns}/${key}=${val}" >> "$BACKUP"
  fi
}

apply_dc() {
  ns="$1"
  key="$2"
  val="$3"
  save_dc "$ns" "$key"
  cmd device_config put "$ns" "$key" "$val" 2>/dev/null || true
}

for key in adservice_system_service_enabled cobalt_logging_enabled enable_logged_topic \
  adservice_error_logging_enabled measurement_enable_app_package_name_logging \
  measurement_enable_source_debug_report fledge_app_package_name_logging \
  fledge_auction_server_enable_debug_reporting fledge_auction_server_api_usage_metrics_enabled \
  fledge_auction_server_enabled_for_report_event fledge_auction_server_enabled_for_report_impression \
  fledge_auction_server_enabled_for_select_ads_mediation; do
  apply_dc adservices "$key" false
done

for key in metrics.reporting-mods metrics.reporting-mods-server \
  metrics.reporting-num-mods metrics.reporting-num-mods-server; do
  apply_dc runtime_native "$key" 0
done

for key in odp_enable_client_error_logging fcp_enable_client_error_logging \
  odp_background_jobs_logging_enabled fcp_enable_background_jobs_logging; do
  apply_dc on_device_personalization "$key" false
done

for key in westworld_logging log_error_model_id_westworld_enabled log_model_id_westworld \
  log_model_version_westworld log_classification_latency_westworld \
  moirai_additional_metrics_enabled mismatch_metrics_v2_enabled; do
  apply_dc odad "$key" false
done

apply_dc activity_manager fgs_start_allowed_log_sample_rate 0
apply_dc activity_manager fgs_start_denied_log_sample_rate 0

echo "enabled" > "$STATE_DIR/state"
echo "ClynkxImmune (Safe Telemetry-Lite) applied."
