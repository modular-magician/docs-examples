resource "google_datastream_connection_profile" "default" {
  display_name              = "Salesforce Marketing Cloud Source"
  location                  = "us-central1"
  connection_profile_id     = "sfmc-profile-${local.name_suffix}"
  create_without_validation = true

  salesforce_marketing_cloud_profile {
    subdomain = "example-subdomain-1"
    oauth_client_credentials {
      client_id = "client-id-1"
      client_secret {
        raw_value = "secret-value-1"
      }
    }
  }
}
