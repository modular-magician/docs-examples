resource "google_monitoring_service" "my_service" {
  service_id   = "my-gke-service-${local.name_suffix}"
  display_name = "My GKE Service"

  gke_service {
    location       = "us-central1"
    cluster_name   = "my-cluster-${local.name_suffix}"
    namespace_name = "my-namespace-${local.name_suffix}"
    service_name   = "my-k8s-service-${local.name_suffix}"
  }
}
