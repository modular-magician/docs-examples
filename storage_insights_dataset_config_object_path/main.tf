resource "google_storage_bucket" "source_projects_bucket" {
  name                        = "my-source-projects-bucket-${local.name_suffix}"
  location                    = "US"
  force_destroy               = true
  uniform_bucket_level_access = true
}

resource "google_storage_bucket_object" "source_projects_file" {
  name    = "source_projects.txt"
  bucket  = google_storage_bucket.source_projects_bucket.name
  content = "projects/123\nprojects/456\n"
}

resource "google_storage_insights_dataset_config" "config_object_path" {
  location                  = "us-central1"
  dataset_config_id         = "my_config_object_path-${local.name_suffix}"
  retention_period_days     = 1
  cloud_storage_object_path = "gs://${google_storage_bucket.source_projects_bucket.name}/${google_storage_bucket_object.source_projects_file.name}"
  identity {
    type = "IDENTITY_TYPE_PER_CONFIG"
  }
  labels = {
    env = "test"
  }
}
