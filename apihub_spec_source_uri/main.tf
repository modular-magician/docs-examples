resource "google_apihub_spec" "default" {
  location     = "us-central1"
  api          = "example-api"
  version      = "example-version"
  spec_id      = "example-uri-spec-${local.name_suffix}"
  display_name = "External OpenAPI Spec"
  source_uri   = "https://example.com/v1/openapi.yaml"

  spec_type {
    enum_values {
      values {
        id = "openapi"
      }
    }
  }
}
