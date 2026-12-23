resource "google_vertex_ai_rag_engine_config" "rag_engine_config" {
  region = "us-central1"
  rag_managed_db_config {
    unprovisioned {
    }
  }
}
