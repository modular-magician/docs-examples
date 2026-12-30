resource "google_compute_ssl_certificate" "default" {
  name        = "my-certificate-${local.name_suffix}"
  description = "a description"

  self_managed {
    certificate = file("../static/ssl_cert/test.crt")
    private_key = file("../static/ssl_cert/test.key")
  }

  lifecycle {
    create_before_destroy = true
  }
}
