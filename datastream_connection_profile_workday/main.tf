resource "google_secret_manager_secret" "secret" {
  secret_id = "wd-secret-${local.name_suffix}"
  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "secret_v1" {
  secret      = google_secret_manager_secret.secret.id
  secret_data = "my-secret-value-1"
}

resource "google_secret_manager_secret_version" "secret_v2" {
  secret      = google_secret_manager_secret.secret.id
  secret_data = "my-secret-value-2"
}

resource "google_datastream_connection_profile" "default" {
  display_name              = "Workday connection profile"
  location                  = "us-central1"
  connection_profile_id     = "wd-profile-${local.name_suffix}"
  create_without_validation = true

  workday_profile {
    host   = "wd3-impl-services1.workday.com"
    tenant = "my_tenant_1"
    oauth_refresh_token_credentials {
      oauth_client_credentials {
        client_id = "my-client-id-1"
        client_secret {
          secret_version = google_secret_manager_secret_version.secret_v1.name
        }
      }
      refresh_token {
        secret_version = google_secret_manager_secret_version.secret_v1.name
      }
    }
  }
}
