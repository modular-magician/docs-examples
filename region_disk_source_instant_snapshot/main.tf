resource "google_compute_region_disk" "source" {
  name          = "source-region-disk-${local.name_suffix}"
  type          = "pd-ssd"
  region        = "us-central1"
  size          = 10
  replica_zones = ["us-central1-a", "us-central1-f"]
}

resource "google_compute_region_instant_snapshot" "instant_snapshot" {
  name        = "my-region-instant-snapshot-${local.name_suffix}"
  region      = "us-central1"
  source_disk = google_compute_region_disk.source.self_link
}

resource "google_compute_region_disk" "regiondisk" {
  name                    = "restored-region-disk-${local.name_suffix}"
  type                    = "pd-ssd"
  region                  = "us-central1"
  size                    = 10
  replica_zones           = ["us-central1-a", "us-central1-f"]
  source_instant_snapshot = google_compute_region_instant_snapshot.instant_snapshot.id
}
