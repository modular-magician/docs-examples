resource "google_service_account" "ray_sa" {
  account_id   = "ray-sa-${local.name_suffix}"
  display_name = "Ray PersistentResource Service Account"
}

resource "google_vertex_ai_persistent_resource" "persistent_resource" {
  name         = "example-persistent-resource-${local.name_suffix}"
  location     = "us-central1"
  display_name = "Ray persistent resource"

  resource_pools {
    id = "ray-head-pool"

    machine_spec {
      machine_type = "n1-standard-8"
    }

    replica_count = "1"
  }

  resource_runtime_spec {
    service_account_spec {
      enable_custom_service_account = true
      service_account               = google_service_account.ray_sa.email
    }

    ray_spec {
      resource_pool_images = {
        "ray-head-pool" = "us-docker.pkg.dev/vertex-ai/training/ray-cpu.2-33.py310:latest"
      }
      head_node_resource_pool_id = "ray-head-pool"

      ray_metric_spec {
        disabled = true
      }

      ray_logs_spec {
        disabled = true
      }
    }
  }
}
