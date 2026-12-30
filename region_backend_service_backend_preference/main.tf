resource "google_compute_network" "default" {
  name                    = "network-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default" {
  name          = "subnet-${local.name_suffix}"
  ip_cidr_range = "10.0.0.0/24"
  region        = "us-central1"
  network       = google_compute_network.default.id
}

resource "google_compute_network_endpoint_group" "default" {
  name                  = "network-endpoint-${local.name_suffix}"
  network               = google_compute_network.default.id
  subnetwork            = google_compute_subnetwork.default.id
  default_port          = "90"
  zone                  = "us-central1-a"
  network_endpoint_type = "GCE_VM_IP_PORT"
}

resource "google_compute_region_health_check" "default" {
  name   = "rbs-health-check-${local.name_suffix}"
  region = "us-central1"
  http_health_check {
    port = 80
  }
}

resource "google_compute_region_backend_service" "default" {
  region                = "us-central1"
  name                  = "region-service-${local.name_suffix}"
  health_checks         = [google_compute_region_health_check.default.self_link]
  protocol              = "HTTP"
  load_balancing_scheme = "INTERNAL_MANAGED"

  backend {
    group                 = google_compute_network_endpoint_group.default.self_link
    balancing_mode        = "RATE"
    max_rate_per_endpoint = 100
    capacity_scaler       = 1.0
    preference            = "DEFAULT"
  }
}
