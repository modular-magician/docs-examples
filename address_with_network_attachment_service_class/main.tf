resource "google_compute_network" "default" {
  name                    = "my-network-${local.name_suffix}"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default" {
  name          = "my-subnet-${local.name_suffix}"
  ip_cidr_range = "10.0.0.0/16"
  region        = "us-central1"
  network       = google_compute_network.default.id
}

resource "google_compute_network_attachment" "default" {
  name                  = "my-network-attachment-${local.name_suffix}"
  region                = "us-central1"
  connection_preference = "ACCEPT_MANUAL"

  producer_accept_lists = [
    "serviceclasses/my-service-class-id",
  ]

  subnetworks = [
    google_compute_subnetwork.default.self_link,
  ]
}

resource "google_compute_address" "default" {
  name               = "my-internal-address-${local.name_suffix}"
  region             = "us-central1"
  address_type       = "INTERNAL"
  purpose            = "GCE_ENDPOINT"
  network_attachment = google_compute_network_attachment.default.self_link
  service_class_id   = "my-service-class-id"

  labels = {
    env = "initial"
  }
}
