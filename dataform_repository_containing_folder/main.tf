resource "google_dataform_team_folder" "team_folder" {
  region       = "us-central1"
  display_name = "my-team-folder-${local.name_suffix}"
}

resource "google_dataform_repository" "dataform_repository" {
  name                         = "dataform_repository-${local.name_suffix}"
  region                       = "us-central1"
  display_name                 = "dataform_repository-${local.name_suffix}"
  containing_folder            = google_dataform_team_folder.team_folder.id
  set_authenticated_user_admin = false

  labels = {
    "single-file-asset-type" = "sql"
  }
}
