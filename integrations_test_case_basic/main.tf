resource "google_integrations_test_case" "example" {
  location     = "us-east4"
  integration  = "my-integration"
  version      = "my-version"
  display_name = "example-case-${local.name_suffix}"
  trigger_id   = "api_trigger/trigger1"
}
