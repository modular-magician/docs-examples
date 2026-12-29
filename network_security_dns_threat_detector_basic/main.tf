resource "google_compute_network" "foobar" {
  name                    = "my-vpc-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_network_security_dns_threat_detector" "default" {
  name                     = "my-threat-detector-${local.name_suffix}"
  location                 = "global"
  threat_detector_provider = "INFOBLOX"
  excluded_networks        = [ google_compute_network.foobar.id ]
  labels                   = {
    foo = "bar"
  }
}
