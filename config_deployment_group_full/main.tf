data "google_project" "project" {}

resource "google_service_account" "sa" {
  account_id   = "dg-sa-${local.name_suffix}"
  display_name = "Infra Manager Deployment Group Test SA"
}

resource "google_project_iam_member" "config_agent" {
  project = data.google_project.project.project_id
  role    = "roles/config.agent"
  member  = "serviceAccount:${google_service_account.sa.email}"
}

resource "google_storage_bucket" "blueprint_bucket" {
  name                        = "dg-bp-bucket-${local.name_suffix}"
  location                    = "US"
  uniform_bucket_level_access = true
  force_destroy               = true
}

resource "google_storage_bucket_iam_member" "blueprint_viewer" {
  bucket = google_storage_bucket.blueprint_bucket.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:${google_service_account.sa.email}"
}

resource "google_storage_bucket_object" "blueprint" {
  name    = "blueprint/main.tf"
  bucket  = google_storage_bucket.blueprint_bucket.name
  content = "output \"hello\" {\n  value = \"world\"\n}\n"
}

resource "time_sleep" "wait_for_iam" {
  create_duration = "30s"

  depends_on = [
    google_project_iam_member.config_agent,
    google_storage_bucket_iam_member.blueprint_viewer,
  ]
}

resource "google_config_deployment" "deployment_1" {
  name            = "dg-dep-1-${local.name_suffix}"
  location        = "us-central1"
  service_account = google_service_account.sa.name
  force_destroy   = true

  terraform_blueprint {
    gcs_source = "gs://${google_storage_bucket.blueprint_bucket.name}/blueprint"
  }

  depends_on = [
    time_sleep.wait_for_iam,
    google_storage_bucket_object.blueprint,
  ]
}

resource "google_config_deployment" "deployment_2" {
  name            = "dg-dep-2-${local.name_suffix}"
  location        = "us-central1"
  service_account = google_service_account.sa.name
  force_destroy   = true

  terraform_blueprint {
    gcs_source = "gs://${google_storage_bucket.blueprint_bucket.name}/blueprint"
  }

  depends_on = [
    time_sleep.wait_for_iam,
    google_storage_bucket_object.blueprint,
  ]
}

resource "google_config_deployment_group" "default" {
  deployment_group_id = "my-dg-full-${local.name_suffix}"
  location            = "us-central1"
  deletion_policy     = "FORCE"

  labels = {
    env = "dev"
  }

  annotations = {
    owner = "team-a"
  }

  deployment_units {
    id         = "unit-1"
    deployment = google_config_deployment.deployment_1.id
  }

  deployment_units {
    id           = "unit-2"
    dependencies = ["unit-1"]
  }
}
