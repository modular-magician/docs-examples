resource "google_dns_policy" "example-policy-ipv6" {
  name = "example-policy-ipv6-${local.name_suffix}"

  alternative_name_server_config {
    target_name_servers {
      ipv6_address    = "fd20:3e9:7a70:680d:0:8::"
      forwarding_path = "default"
    }
  }

  networks {
    network_url = google_compute_network.network-1.id
  }
}

resource "google_compute_network" "network-1" {
  name                    = "network-1-${local.name_suffix}"
  auto_create_subnetworks = false
}
