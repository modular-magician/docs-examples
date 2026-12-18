data "google_project" "project" {}

resource "google_redis_cluster" "cluster-endpoints" {
  name                        = "endpoints-cluster-${local.name_suffix}"
  shard_count                 = 1
  region                      = "northamerica-south1"
  node_type                   = "REDIS_SHARED_CORE_NANO"
  deletion_protection_enabled = false

  cluster_endpoints {
    connections {
      psc_auto_connection {
        network    = google_compute_network.consumer_net.id
        project_id = data.google_project.project.project_id
      }
    }
  }

  depends_on = [
    google_network_connectivity_service_connection_policy.default,
  ]
}

resource "google_network_connectivity_service_connection_policy" "default" {
  name          = "endpoints-policy-${local.name_suffix}"
  location      = "northamerica-south1"
  service_class = "gcp-memorystore-redis"
  description   = "my basic service connection policy"
  network       = google_compute_network.consumer_net.id
  psc_config {
    subnetworks = [google_compute_subnetwork.consumer_subnet.id]
  }
}

resource "google_compute_subnetwork" "consumer_subnet" {
  name          = "endpoints-subnet-${local.name_suffix}"
  ip_cidr_range = "10.0.0.248/29"
  region        = "northamerica-south1"
  network       = google_compute_network.consumer_net.id
}

resource "google_compute_network" "consumer_net" {
  name                    = "endpoints-network-${local.name_suffix}"
  auto_create_subnetworks = false
}
