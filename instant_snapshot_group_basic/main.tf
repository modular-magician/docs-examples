resource "google_compute_disk" "disk" {
  name = "example-disk-${local.name_suffix}"
  type = "pd-ssd"
  zone = "us-central1-a"
  size = 10
}

resource "google_compute_resource_policy" "policy" {
  name   = "consistency-group-${local.name_suffix}"
  region = "us-central1"
  disk_consistency_group_policy {
    enabled = true
  }
}

resource "google_compute_disk_resource_policy_attachment" "attachment" {
  name = google_compute_resource_policy.policy.name
  disk = google_compute_disk.disk.name
  zone = "us-central1-a"
}

resource "google_compute_instant_snapshot_group" "default" {
  name                     = "instant-snapshot-group-${local.name_suffix}"
  zone                     = "us-central1-a"
  source_consistency_group = google_compute_resource_policy.policy.self_link

  depends_on = [google_compute_disk_resource_policy_attachment.attachment]
}
