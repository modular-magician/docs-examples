resource "google_compute_region_ssl_certificate" "default" {
  region      = "us-central1"
  name        = "my-certificate-${local.name_suffix}"
  description = "a description"
  type        = "SELF_MANAGED"
  self_managed {
    certificate = file("../static/ssl_cert/test.crt")
    private_key = file("../static/ssl_cert/test.key")
  }

  lifecycle {
    create_before_destroy = true
  }
}
