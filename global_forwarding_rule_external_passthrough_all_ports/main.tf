resource "google_compute_global_forwarding_rule" "default" {
  name                  = "fr-allports-${local.name_suffix}"
  ip_protocol           = "TCP"
  all_ports             = true
  load_balancing_scheme = "EXTERNAL_PASSTHROUGH"
  backend_service       = google_compute_backend_service.default.id
  ip_addresses = [
    google_compute_global_address.group0.address,
    google_compute_global_address.group1.address,
  ]
}

resource "google_compute_backend_service" "default" {
  name                  = "bs-allports-${local.name_suffix}"
  protocol              = "UNSPECIFIED"
  load_balancing_scheme = "EXTERNAL_PASSTHROUGH"
}

resource "google_compute_global_address" "group0" {
  name    = "addr0-allports-${local.name_suffix}"
  purpose = "PASSTHROUGH_LOAD_BALANCER_AVAILABILITY_GROUP0"
}

resource "google_compute_global_address" "group1" {
  name    = "addr1-allports-${local.name_suffix}"
  purpose = "PASSTHROUGH_LOAD_BALANCER_AVAILABILITY_GROUP1"
}
