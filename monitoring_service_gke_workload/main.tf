resource "google_monitoring_service" "my_service" {
  service_id   = "my-gke-workload-service-${local.name_suffix}"
  display_name = "My GKE Workload Service"

  gke_workload {
    location                  = "us-central1"
    cluster_name              = "my-cluster-${local.name_suffix}"
    namespace_name            = "my-namespace-${local.name_suffix}"
    top_level_controller_type = "Deployment"
    top_level_controller_name = "my-workload-${local.name_suffix}"
  }
}
