data "google_client_config" "current" {}

resource "google_compute_network" "psc_network" {
  name                    = "psc-network-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "psc_subnet" {
  name          = "psc-subnet-${local.name_suffix}"
  ip_cidr_range = "10.2.0.0/16"
  region        = "us-central1"
  network       = google_compute_network.psc_network.id
}

resource "google_network_connectivity_service_connection_policy" "default" {
  name          = "psc-policy-${local.name_suffix}"
  location      = "us-central1"
  service_class = "google-cloud-filestore"
  network       = google_compute_network.psc_network.id
  psc_config {
    subnetworks = [google_compute_subnetwork.psc_subnet.id]
  }
}

resource "google_filestore_instance" "instance" {
  depends_on = [
    google_network_connectivity_service_connection_policy.default
  ]
  name        = "test-instance-${local.name_suffix}"
  location    = "us-central1"
  tier        = "REGIONAL"
  description = "An instance created during testing."
  protocol    = "NFS_V4_1"

  file_shares {
    capacity_gb = 1024
    name        = "share1"

    nfs_export_options {
      ip_ranges = ["70.0.0.1/24"]
      network   = google_compute_network.psc_network.name
    }
  }

  networks {
    network      = google_compute_network.psc_network.name
    modes        = ["MODE_IPV4"]
    connect_mode = "PRIVATE_SERVICE_CONNECT"
    psc_config {
      endpoint_project     = data.google_client_config.current.project
      requested_ip_address = "10.2.0.10"
    }
  }
}
