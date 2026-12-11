resource "google_discovery_engine_schema" "struct" {
  location      = google_discovery_engine_data_store.struct.location
  data_store_id = google_discovery_engine_data_store.struct.data_store_id
  schema_id     = "schema-id-${local.name_suffix}"
  struct_schema = jsonencode({
    "$schema"             = "https://json-schema.org/draft/2020-12/schema"
    type                  = "object"
    datetime_detection    = true
    geolocation_detection = true
  })
}

resource "google_discovery_engine_data_store" "struct" {
  location                     = "global"
  data_store_id                = "data-store-id-${local.name_suffix}"
  display_name                 = "tf-test-structured-datastore"
  industry_vertical            = "GENERIC"
  content_config               = "NO_CONTENT"
  solution_types               = ["SOLUTION_TYPE_SEARCH"]
  create_advanced_site_search  = false
  skip_default_schema_creation = true
}
