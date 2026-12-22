resource "google_compute_region_ssl_certificate" "default" {
  region      = "us-central1"
  name        = "my-certificate-${local.name_suffix}"
  description = "a description"
  self_managed {
    certificate            = file("../static/ssl_cert/test.crt")
    private_key_wo         = file("../static/ssl_cert/test.key")
    private_key_wo_version = parseint(filesha256("../static/ssl_cert/test.key"), 16) % pow(2, 32)
  }

  lifecycle {
    create_before_destroy = true
  }
}
