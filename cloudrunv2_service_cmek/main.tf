resource "google_cloud_run_v2_service" "default" {
  name                = "cloudrun-service-${local.name_suffix}"
  location            = "us-central1"
  deletion_protection = false

  template {
    encryption_key                   = "my-key-${local.name_suffix}"
    encryption_key_revocation_action = "SHUTDOWN"
    encryption_key_shutdown_duration = "3600s"
    containers {
      image = "us-docker.pkg.dev/cloudrun/container/hello"
    }
  }
}
