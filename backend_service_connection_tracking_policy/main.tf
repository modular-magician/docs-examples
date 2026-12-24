resource "google_compute_backend_service" "default" {
  name                  = "backend-service-${local.name_suffix}"
  load_balancing_scheme = "EXTERNAL_PASSTHROUGH"
  protocol              = "UNSPECIFIED"

  connection_tracking_policy {
    connection_persistence_on_unhealthy_backends = "NEVER_PERSIST"
    tracking_mode                                = "PER_CONNECTION"
  }
}
