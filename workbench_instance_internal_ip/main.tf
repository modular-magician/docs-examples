resource "google_compute_network" "my_network" {
  name                    = "wbi-internal-ip-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "my_subnetwork" {
  name          = "wbi-internal-ip-${local.name_suffix}"
  network       = google_compute_network.my_network.id
  region        = "us-central1"
  ip_cidr_range = "10.0.1.0/24"
}

resource "google_compute_address" "internal" {
  name         = "wbi-internal-ip-${local.name_suffix}"
  subnetwork   = google_compute_subnetwork.my_subnetwork.id
  address_type = "INTERNAL"
  region       = "us-central1"
}

resource "google_workbench_instance" "instance" {
  name     = "workbench-instance-${local.name_suffix}"
  location = "us-central1-a"

  gce_setup {
    machine_type = "n4-standard-2"
    boot_disk {
      disk_type = "HYPERDISK_BALANCED"
    }
    network_interfaces {
      network     = google_compute_network.my_network.id
      subnet      = google_compute_subnetwork.my_subnetwork.id
      internal_ip = google_compute_address.internal.address
    }
  }
}
