resource "google_datastream_connection_profile" "default" {
  display_name              = "Dataverse Source"
  location                  = "us-central1"
  connection_profile_id     = "dataverse-profile-${local.name_suffix}"
  create_without_validation = true

  dataverse_profile {
    tenant_id       = "00000000-0000-0000-0000-000000000001"
    environment_url = "org1.crm.dynamics.com"
    oauth_client_credentials {
      client_id = "client-id-1"
      client_secret {
        raw_value = "secret-value-1"
      }
    }
  }
}
