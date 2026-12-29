resource "google_compute_network" "network-1" {
  name                    = "network-1-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_dns_response_policy" "example-response-policy" {
  response_policy_name = "example-response-policy-labels-${local.name_suffix}"

  networks {
    network_url = google_compute_network.network-1.id
  }

  labels = {
    env  = "test"
    team = "dns"
  }
}
