resource "google_compute_disk" "default" {
  name  = "test-disk-license-codes-${local.name_suffix}"
  type  = "pd-ssd"
  zone  = "us-central1-a"

  license_codes = ["2147286739765738111"]
}
