resource "google_compute_vpn_gateway" "target_gateway" {
  name    = "vpn-labels-${local.name_suffix}"
  network = google_compute_network.network1.id
  labels = {
    env  = "test"
    team = "networking"
  }
}

resource "google_compute_network" "network1" {
  name = "network-labels-${local.name_suffix}"
}
