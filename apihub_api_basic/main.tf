resource "google_apihub_api" "default" {
  location     = "us-central1"
  api_id       = "example-api-${local.name_suffix}"
  display_name = "Example API"
}
