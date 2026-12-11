resource "google_apihub_api" "default" {
  location     = "us-central1"
  api_id       = "example-api-full-${local.name_suffix}"
  display_name = "Example API"
  description  = "Initial API description"
  fingerprint  = "fp-1-example-api-full-${local.name_suffix}"

  documentation {
    external_uri = "https://example.com/docs/v1"
  }

  owner {
    display_name = "API Team"
    email        = "api-team@example.com"
  }
}
