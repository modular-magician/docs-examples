data "google_compute_image" "debian" {
  family  = "debian-12"
  project = "debian-cloud"
}

resource "google_compute_disk" "persistent" {
  name  = "example-disk-${local.name_suffix}"
  image = data.google_compute_image.debian.self_link
  size  = 10
  type  = "pd-ssd"
  zone  = "us-central1-a"
}

resource "google_compute_image" "example" {
  name          = "example-full-image-${local.name_suffix}"
  source_disk   = google_compute_disk.persistent.id
  source_type   = "RAW"
  architecture  = "X86_64"
  license_codes = ["2147286739765738111"]
}
