resource "google_dataform_folder" "dataform_folder_root" {
  region = "us-central1"
  display_name = "Root Folder-${local.name_suffix}"
}

resource "google_dataform_folder" "dataform_folder_full" {
  region = "us-central1"
  display_name = "Nested Folder-${local.name_suffix}"
  containing_folder = google_dataform_folder.dataform_folder_root.id
}
