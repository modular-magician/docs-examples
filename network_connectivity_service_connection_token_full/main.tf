resource "google_compute_network" "default" {
  name                    = "my-network-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_network_connectivity_service_connection_token" "default" {
  name        = "my-service-connection-token-${local.name_suffix}"
  location    = "us-central1"
  description = "A description of the service connection token"
  network     = google_compute_network.default.id
  labels = {
    env = "test"
  }
}
