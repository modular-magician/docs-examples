resource "google_compute_forwarding_rule" "base" {
  depends_on = [google_compute_subnetwork.proxy]

  name                  = "metadata-filters-forwarding-rule-${local.name_suffix}-base"
  region                = "us-central1"
  ip_protocol           = "TCP"
  load_balancing_scheme = "INTERNAL_MANAGED"
  port_range            = "80-80"
  target                = google_compute_region_target_http_proxy.default.self_link
  network               = google_compute_network.default.id
  subnetwork            = google_compute_subnetwork.default.id
  network_tier          = "PREMIUM"
}

resource "google_compute_forwarding_rule" "default" {
  depends_on = [
    google_compute_subnetwork.proxy,
    google_compute_forwarding_rule.base,
  ]

  name                  = "metadata-filters-forwarding-rule-${local.name_suffix}"
  region                = "us-central1"
  ip_protocol           = "TCP"
  load_balancing_scheme = "INTERNAL_MANAGED"
  port_range            = "80-80"
  target                = google_compute_region_target_http_proxy.default.self_link
  network               = google_compute_network.default.id
  subnetwork            = google_compute_subnetwork.default.id
  network_tier          = "PREMIUM"

  metadata_filters {
    filter_match_criteria = "MATCH_ANY"
    filter_labels {
      name  = "PLANET"
      value = "MARS"
    }
  }
}

resource "google_compute_region_target_http_proxy" "default" {
  region  = "us-central1"
  name    = "metadata-filters-proxy-${local.name_suffix}"
  url_map = google_compute_region_url_map.default.id
}

resource "google_compute_region_url_map" "default" {
  region          = "us-central1"
  name            = "metadata-filters-url-map-${local.name_suffix}"
  default_service = google_compute_region_backend_service.default.id
}

resource "google_compute_region_backend_service" "default" {
  region                = "us-central1"
  name                  = "metadata-filters-backend-${local.name_suffix}"
  load_balancing_scheme = "INTERNAL_MANAGED"
  protocol              = "HTTP"
}

resource "google_compute_network" "default" {
  name                    = "metadata-filters-net-${local.name_suffix}"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "default" {
  name          = "metadata-filters-net-${local.name_suffix}-default"
  ip_cidr_range = "10.1.2.0/24"
  region        = "us-central1"
  network       = google_compute_network.default.id
}

resource "google_compute_subnetwork" "proxy" {
  name          = "metadata-filters-net-${local.name_suffix}-proxy"
  ip_cidr_range = "10.129.0.0/26"
  region        = "us-central1"
  network       = google_compute_network.default.id
  purpose       = "REGIONAL_MANAGED_PROXY"
  role          = "ACTIVE"
}
