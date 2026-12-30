resource "google_datastream_connection_profile" "default" {
  display_name              = "Salesforce Source"
  location                  = "us-central1"
  connection_profile_id     = "sf-oauth2-profile-${local.name_suffix}"
  create_without_validation = true

  salesforce_profile {
    domain = "org1.my.salesforce.com"
    oauth2_client_credentials {
      client_id     = "client-id-1"
      client_secret = "secret-value-1"
    }
  }
}
