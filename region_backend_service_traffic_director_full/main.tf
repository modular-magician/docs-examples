resource "google_compute_region_health_check" "default" {
  name   = "rbs-health-check-${local.name_suffix}"
  region = "us-central1"
  http_health_check {
    port = 80
  }
}

resource "google_network_security_client_tls_policy" "default" {
  name        = "client-tls-policy-${local.name_suffix}"
  location    = "us-central1"
  description = "example description"
  sni         = "secure.example.com"
  client_certificate {
    certificate_provider_instance {
      plugin_instance = "google_cloud_private_spiffe"
    }
  }
  server_validation_ca {
    certificate_provider_instance {
      plugin_instance = "google_cloud_private_spiffe"
    }
  }
}

resource "google_compute_region_backend_service" "default" {
  region                = "us-central1"
  name                  = "region-service-${local.name_suffix}"
  health_checks         = [google_compute_region_health_check.default.self_link]
  protocol              = "HTTPS"
  load_balancing_scheme = "INTERNAL_SELF_MANAGED"

  locality_lb_policies {
    custom_policy {
      name = "myorg.CustomPolicy"
      data = "{\"foo\": \"bar\"}"
    }
  }
  locality_lb_policies {
    policy {
      name = "ROUND_ROBIN"
    }
  }

  max_stream_duration {
    seconds = "10"
    nanos   = 500
  }

  security_settings {
    client_tls_policy = "//networksecurity.googleapis.com/${google_network_security_client_tls_policy.default.id}"
    subject_alt_names = ["test-ca"]
  }
}
