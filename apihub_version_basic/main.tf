resource "google_apihub_api" "example" {
  location     = "us-central1"
  api_id       = "example-api-${local.name_suffix}"
  display_name = "Example API"
}

resource "google_apihub_version" "default" {
  location     = "us-central1"
  api          = google_apihub_api.example.api_id
  version_id   = "example-version-${local.name_suffix}"
  display_name = "v1.0.0"
}
