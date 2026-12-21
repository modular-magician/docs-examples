resource "google_monitoring_service" "my_service" {
  service_id   = "my-gke-namespace-service-${local.name_suffix}"
  display_name = "My GKE Namespace Service"

  gke_namespace {
    location       = "us-central1"
    cluster_name   = "my-cluster-${local.name_suffix}"
    namespace_name = "my-namespace-${local.name_suffix}"
  }
}
