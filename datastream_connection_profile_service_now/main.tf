resource "google_secret_manager_secret" "secret" {
  secret_id = "sn-secret-${local.name_suffix}"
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
  display_name              = "ServiceNow connection profile"
  location                  = "us-central1"
  connection_profile_id     = "sn-profile-${local.name_suffix}"
  create_without_validation = true

  service_now_profile {
    instance = "dev12345"
    user_password_credentials {
      username = "my-user"
      password {
        secret_version = google_secret_manager_secret_version.secret_v1.name
      }
    }
  }
}
