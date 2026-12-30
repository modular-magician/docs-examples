resource "google_service_account" "service_account" {
  account_id   = "drp-sa-${local.name_suffix}"
  display_name = "Vertex AI Deployment Resource Pool Service Account"
}

resource "google_vertex_ai_deployment_resource_pool" "deployment_resource_pool" {
  region = "us-central1"
  name   = "example-drp-full-${local.name_suffix}"

  dedicated_resources {
    machine_spec {
      machine_type       = "a2-highgpu-1g"
      accelerator_type   = "NVIDIA_TESLA_A100"
      accelerator_count  = 1
      gpu_partition_size = "1g.5gb"

      reservation_affinity {
        reservation_affinity_type = "NO_RESERVATION"
      }
    }

    min_replica_count      = 2
    max_replica_count      = 2
    required_replica_count = 1
    spot                   = true
  }

  encryption_spec {
    kms_key_name = "kms-name-${local.name_suffix}"
  }

  service_account           = google_service_account.service_account.email
  disable_container_logging = true
}
