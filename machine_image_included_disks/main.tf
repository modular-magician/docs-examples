resource "google_compute_region_disk" "cmek_region_disk" {
  name          = "my-cmek-region-disk-${local.name_suffix}"
  type          = "pd-balanced"
  region        = "us-central1"
  replica_zones = ["us-central1-a", "us-central1-f"]
  size          = 10

  disk_encryption_key {
    kms_key_name = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key"
  }
}

resource "google_compute_disk" "secondary_disk" {
  name = "my-secondary-disk-${local.name_suffix}"
  type = "pd-standard"
  zone = "us-central1-a"
  size = 10
}

resource "google_compute_instance" "vm" {
  name         = "my-vm-${local.name_suffix}"
  machine_type = "e2-medium"
  zone         = "us-central1-a"

  boot_disk {
    device_name = "boot-disk"
    initialize_params {
      image = "debian-cloud/debian-13"
    }
  }

  attached_disk {
    source            = google_compute_region_disk.cmek_region_disk.self_link
    device_name       = "cmek-region-disk"
    kms_key_self_link = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key"
  }

  attached_disk {
    source      = google_compute_disk.secondary_disk.self_link
    device_name = "secondary-disk"
  }

  network_interface {
    network = "default"
  }
}

resource "google_compute_machine_image" "image" {
  name            = "my-image-${local.name_suffix}"
  source_instance = google_compute_instance.vm.self_link
  params {
    included_disks = ["boot-disk", "cmek-region-disk"]
  }
  source_disk_encryption_keys {
    source_disk = google_compute_region_disk.cmek_region_disk.self_link
    disk_encryption_key {
      kms_key_name = "projects/keys-project/locations/global/keyRings/key-ring/cryptoKeys/crypto-key"
    }
  }
}
