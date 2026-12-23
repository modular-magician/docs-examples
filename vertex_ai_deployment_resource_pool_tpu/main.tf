resource "google_vertex_ai_deployment_resource_pool" "deployment_resource_pool" {
  region = "us-central1"
  name   = "example-drp-tpu-${local.name_suffix}"

  dedicated_resources {
    machine_spec {
      machine_type = "ct5lp-hightpu-4t"
      tpu_topology = "2x2"
    }

    min_replica_count = 1
    max_replica_count = 1
  }
}
