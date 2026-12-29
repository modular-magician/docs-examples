resource "google_monitoring_service" "cloud_run_service" {
  service_id   = "my-cloud-run-service-${local.name_suffix}"
  display_name = "My Cloud Run Service"

  cloud_run {
    service_name = "my-cloud-run-service"
    location     = "us-central1"
  }
}
