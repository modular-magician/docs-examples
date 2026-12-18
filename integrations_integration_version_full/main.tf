resource "google_service_account" "sa1" {
  account_id   = "int-ver-sa1-${local.name_suffix}"
  display_name = "Integration Version Service Account"
}

resource "google_integrations_integration_version" "example" {
  location                    = "us-east4"
  integration                 = "example-integration-${local.name_suffix}"
  description                 = "Full integration version"
  user_label                  = "v1-label"
  database_persistence_policy = "DATABASE_PERSISTENCE_ASYNC"
  enable_variable_masking     = true
  run_as_service_account      = google_service_account.sa1.email
  created_from_template       = "template-alpha"

  cloud_logging_details {
    cloud_logging_severity = "INFO"
    enable_cloud_logging   = true
  }
}
