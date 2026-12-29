resource "google_apihub_external_api" "default" {
  location        = "us-central1"
  external_api_id = "example-external-api-${local.name_suffix}"
  display_name    = "Example External API"
}
