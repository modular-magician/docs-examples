resource "google_discovery_engine_data_store" "basic" {
  location                    = "global"
  data_store_id               = "ds-id-${local.name_suffix}"
  display_name                = "Example data store"
  industry_vertical           = "GENERIC"
  content_config              = "NO_CONTENT"
  solution_types              = ["SOLUTION_TYPE_SEARCH"]
  create_advanced_site_search = false
}

resource "google_discovery_engine_search_engine" "basic" {
  engine_id         = "eng-id-${local.name_suffix}"
  collection_id     = "default_collection"
  location          = google_discovery_engine_data_store.basic.location
  display_name      = "Example search engine"
  data_store_ids    = [google_discovery_engine_data_store.basic.data_store_id]
  industry_vertical = "GENERIC"
  search_engine_config {}
}

resource "google_discovery_engine_data_store_serving_config" "basic" {
  location          = google_discovery_engine_data_store.basic.location
  data_store_id     = google_discovery_engine_data_store.basic.data_store_id
  serving_config_id = "sc-id-${local.name_suffix}"
  display_name      = "Example serving config"
  solution_type     = "SOLUTION_TYPE_SEARCH"

  depends_on = [google_discovery_engine_search_engine.basic]
}
