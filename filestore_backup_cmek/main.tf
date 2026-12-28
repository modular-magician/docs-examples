resource "google_filestore_instance" "instance" {
  name     = "fs-inst-cmek-${local.name_suffix}"
  location = "us-central1"
  tier     = "ENTERPRISE"

  file_shares {
    capacity_gb = 1024
    name        = "share1"
  }

  networks {
    network = "default"
    modes   = ["MODE_IPV4"]
  }
}

resource "google_filestore_backup" "backup" {
  name              = "fs-bkup-cmek-${local.name_suffix}"
  location          = "us-central1"
  description       = "This is a filestore backup with CMEK for the test instance"
  source_instance   = google_filestore_instance.instance.id
  source_file_share = "share1"
  kms_key_name      = "kms-key-${local.name_suffix}"

  labels = {
    "files"       = "label1"
    "other-label" = "label2"
  }
}
