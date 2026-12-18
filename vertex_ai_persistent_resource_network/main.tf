resource "google_vertex_ai_persistent_resource" "persistent_resource" {
  name         = "example-persistent-resource-${local.name_suffix}"
  location     = "us-central1"
  display_name = "test-persistent-resource-full"

  labels = {
    env = "test"
  }

  # Network peering for Vertex AI
  network = "projects/${data.google_project.project.number}/global/networks/${data.google_compute_network.vertex_network.name}"

  # Reserved IP ranges under the VPC for the persistent resource
  reserved_ip_ranges = [data.google_compute_global_address.vertex_range.name]

  # Customer-managed encryption key (requires roles/cloudkms.cryptoKeyEncrypterDecrypter
  # on the Vertex AI service agent)
  encryption_spec {
    kms_key_name = "example-key-${local.name_suffix}"
  }

  # PSC-I configuration
  psc_interface_config {
    network_attachment = data.google_compute_network_attachment.psc_attachment.id

    dns_peering_configs {
      domain         = "example.com."
      target_project = data.google_project.project.project_id
      target_network = data.google_compute_network.vertex_network.name
    }
  }

  resource_pools {
    id = "vpr-resource-pool-${local.name_suffix}"

    replica_count = "1"
    
    machine_spec {
      machine_type = "n1-standard-4"
    }

    disk_spec {
      boot_disk_size_gb = 200
      boot_disk_type    = "pd-ssd"
    }
  }

  resource_runtime_spec {
    service_account_spec {
      enable_custom_service_account = true
    }
  }
}

# Existing VPC network peered with servicenetworking.googleapis.com
data "google_compute_network" "vertex_network" {
  name = "vertex-network-${local.name_suffix}"
}

# Existing reserved IP range for Vertex AI peering
data "google_compute_global_address" "vertex_range" {
  name = "vertex-ip-range-${local.name_suffix}"
}

# Existing network attachment for PSC-I
# Vertex AI retains PSC-I endpoints on the network attachment for 24 hours
# after PersistentResource deletion, so manage it independently.
data "google_compute_network_attachment" "psc_attachment" {
  name   = "psc-attachment-${local.name_suffix}"
  region = "us-central1"
}

data "google_project" "project" {}
