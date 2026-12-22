data "google_compute_default_service_account" "default" {}

resource "google_compute_snapshot" "snapshot" {
  name                    = "my-snapshot-${local.name_suffix}"
  zone                    = "us-central1-a"
  source_instant_snapshot = google_compute_instant_snapshot.instant_snapshot.id

  snapshot_encryption_key {
    kms_key_self_link       = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key-${local.name_suffix}"
    kms_key_service_account = data.google_compute_default_service_account.default.email
  }

  source_instant_snapshot_encryption_key {
    kms_key_name            = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key-${local.name_suffix}"
    kms_key_service_account = data.google_compute_default_service_account.default.email
  }
}

resource "google_compute_instant_snapshot" "instant_snapshot" {
  name        = "my-instant-snapshot-${local.name_suffix}"
  source_disk = google_compute_disk.persistent.self_link
  zone        = google_compute_disk.persistent.zone
}

data "google_compute_image" "debian" {
  family  = "debian-13"
  project = "debian-cloud"
}

resource "google_compute_disk" "persistent" {
  name  = "debian-disk-${local.name_suffix}"
  image = data.google_compute_image.debian.self_link
  size  = 10
  type  = "pd-ssd"
  zone  = "us-central1-a"

  disk_encryption_key {
    kms_key_self_link       = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key-${local.name_suffix}"
    kms_key_service_account = data.google_compute_default_service_account.default.email
  }
}
