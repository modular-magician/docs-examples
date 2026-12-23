resource "google_compute_backend_service" "default" {
  name                  = "backend-service-metadatas-${local.name_suffix}"
  load_balancing_scheme = "INTERNAL_SELF_MANAGED"
  metadatas = {
    env  = "dev"
    team = "platform"
  }
}
