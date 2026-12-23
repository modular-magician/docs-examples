resource "google_discovery_engine_acl_config" "acl_config" {
  location = "us"
  idp_config {
    idp_type = "GSUITE"
  }
}

resource "google_discovery_engine_identity_mapping_store" "ims" {
  location                  = google_discovery_engine_acl_config.acl_config.location
  identity_mapping_store_id = "identity-mapping-store-id-${local.name_suffix}"
}

resource "google_discovery_engine_data_store" "identity_mapping_store" {
  location                     = google_discovery_engine_identity_mapping_store.ims.location
  data_store_id                = "data-store-id-${local.name_suffix}"
  display_name                 = "tf-test-identity-mapping-store-datastore"
  industry_vertical            = "GENERIC"
  content_config               = "NO_CONTENT"
  solution_types               = ["SOLUTION_TYPE_SEARCH"]
  acl_enabled                  = true
  identity_mapping_store       = google_discovery_engine_identity_mapping_store.ims.name
  create_advanced_site_search  = false
  skip_default_schema_creation = false
}
