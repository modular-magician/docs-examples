resource "google_compute_target_https_proxy" "default" {
  name                 = "authz-proxy-${local.name_suffix}"
  url_map              = google_compute_url_map.default.id
  authorization_policy = google_network_security_authorization_policy.default.id
}

resource "google_network_security_authorization_policy" "default" {
  name     = "my-authz-policy-${local.name_suffix}"
  location = "global"
  action   = "ALLOW"
}

resource "google_compute_url_map" "default" {
  name            = "url-map-${local.name_suffix}"
  default_service = google_compute_backend_service.default.id
}

resource "google_compute_backend_service" "default" {
  name                  = "backend-service-${local.name_suffix}"
  load_balancing_scheme = "INTERNAL_SELF_MANAGED"
  health_checks         = [google_compute_health_check.default.id]
}

resource "google_compute_health_check" "default" {
  name               = "http-health-check-${local.name_suffix}"
  check_interval_sec = 1
  timeout_sec        = 1

  http_health_check {
    port = 80
  }
}
