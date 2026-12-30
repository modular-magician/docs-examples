resource "google_dataform_repository" "dataform_repository" {
  name                         = "dataform_repository-${local.name_suffix}"
  region                       = "us-central1"
  set_authenticated_user_admin = true

  end_user_auth_config {
    oauth_config {
      additional_oauth_scopes = [
        "https://www.googleapis.com/auth/drive.readonly",
      ]
    }
  }
}
