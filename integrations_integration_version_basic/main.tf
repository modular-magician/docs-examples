resource "google_integrations_integration_version" "example" {
  location    = "us-east4"
  integration = "example-integration-${local.name_suffix}"
  description = "Basic integration version"
}
