# After deploying the model, configure the endpoint's traffic_split in a
# separate apply to route prediction traffic to this deployed model.
resource "google_vertex_ai_endpoint_deployed_model" "deployed_model" {
  endpoint          = google_vertex_ai_endpoint.endpoint.id
  deployed_model_id = "1234567890"
  model             = "${google_vertex_ai_model.model.id}@${google_vertex_ai_model.model.version_id}"

  dedicated_resources {
    machine_spec {
      machine_type = "n1-standard-2"
    }

    min_replica_count = 1
    max_replica_count = 1
  }
}

resource "google_vertex_ai_endpoint" "endpoint" {
  name         = "endpoint-name-${local.name_suffix}"
  display_name = "Terraform deployed model endpoint"
  location     = "us-central1"
  region       = "us-central1"
}

resource "google_vertex_ai_model" "model" {
  model_id     = "model-id-${local.name_suffix}"
  region       = "us-central1"
  source_model = "projects/my-project-name/locations/us-central1/models/my-source-model"
}
