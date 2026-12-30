resource "google_apihub_plugin" "apihub_plugin_basic" {
  location        = "us-central1"
  display_name    = "Test Plugin"
  plugin_id       = "plugin-basic-${local.name_suffix}"
  plugin_category = "API_GATEWAY"
  actions_config {
    id           = "sync-metadata"
    display_name = "Sync Metadata"
    description  = "Syncs API metadata."
    trigger_mode = "NON_API_HUB_MANAGED"
  }
}
