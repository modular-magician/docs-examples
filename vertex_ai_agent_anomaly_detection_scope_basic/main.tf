resource "google_logging_project_bucket_config" "aad-log-bucket-${local.name_suffix}" {
  project          = data.google_project.project.project_id
  location         = "us"
  retention_days   = 30
  bucket_id        = "aad-log-bucket-${local.name_suffix}"
  enable_analytics = true
}

resource "google_vertex_ai_agent_anomaly_detection_scope" "scope" {
  region                           = "us"
  agent_anomaly_detection_scope_id = "agent-anomaly-detection-scope-${local.name_suffix}"
  display_name                     = "Basic AAD scope"
  auto_enroll                      = true
  log_buckets = [
    google_logging_project_bucket_config.aad-log-bucket-${local.name_suffix}.id,
  ]
  observability_buckets = [
    "projects/${data.google_project.project.project_id}/locations/us/buckets/_Trace/datasets/Spans",
  ]
  encryption_spec {
    kms_key_name = "projects/keys-project/locations/us/keyRings/key-ring/cryptoKeys/crypto-key"
  }
}

data "google_project" "project" {
}
