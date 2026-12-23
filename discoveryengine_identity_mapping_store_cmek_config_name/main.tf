resource "google_discovery_engine_acl_config" "basic" {
  location = "us"
  idp_config {
    idp_type = "GSUITE"
  }
}

resource "google_discovery_engine_identity_mapping_store" "cmek_config_name" {
  location                  = google_discovery_engine_acl_config.basic.location
  identity_mapping_store_id = "identity-mapping-store-id-${local.name_suffix}"
  cmek_config_name          = "cmek-config-name-${local.name_suffix}"
}
