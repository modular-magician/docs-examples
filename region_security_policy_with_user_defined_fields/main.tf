# First activate advanced network DDoS protection for the desired region
resource "google_compute_region_security_policy" "policyddosprotection" {
  region      = "us-west1"
  name        = "my-ddos-policy-${local.name_suffix}"
  description = "policy for activating network DDoS protection for the desired region"
  type        = "CLOUD_ARMOR_NETWORK"
  ddos_protection_config {
    ddos_protection = "ADVANCED_PREVIEW"
  }
}

resource "google_compute_network_edge_security_service" "edge_sec_service" {
  region          = "us-west1"
  name            = "my-edge-sec-service-${local.name_suffix}"
  description     = "linking policy to edge security service"
  security_policy = google_compute_region_security_policy.policyddosprotection.self_link
}

resource "google_compute_region_security_policy" "region-sec-policy-user-defined-fields" {
  region      = "us-west1"
  name        = "my-sec-policy-user-defined-fields-${local.name_suffix}"
  description = "with user defined fields"
  type        = "CLOUD_ARMOR_NETWORK"
  user_defined_fields {
    name   = "SIG1_AT_0"
    base   = "UDP"
    offset = 8
    size   = 2
    mask   = "0x8F00"
  }
  user_defined_fields {
    name   = "SIG2_AT_8"
    base   = "UDP"
    offset = 16
    size   = 4
    mask   = "0xFFFFFFFF"
  }
  depends_on = [google_compute_network_edge_security_service.edge_sec_service]
}
