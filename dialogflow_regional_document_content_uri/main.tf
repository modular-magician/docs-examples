resource "google_storage_bucket" "bucket" {
  name                        = "dialogflow-doc-bucket-${local.name_suffix}"
  location                    = "US-CENTRAL1"
  uniform_bucket_level_access = true
  force_destroy               = true
}

resource "google_storage_bucket_object" "document" {
  name    = "document.txt"
  bucket  = google_storage_bucket.bucket.name
  content = "Dialogflow knowledge base document content."
}

resource "google_dialogflow_knowledge_base" "kb" {
  location     = "us-central1"
  display_name = "gcs-knowledge-base-${local.name_suffix}"
}

resource "google_dialogflow_regional_document" "default" {
  location        = "us-central1"
  knowledge_base  = google_dialogflow_knowledge_base.kb.knowledge_base_id
  display_name    = "gcs-document-${local.name_suffix}"
  mime_type       = "text/plain"
  knowledge_types = ["EXTRACTIVE_QA"]
  content_uri     = "gs://${google_storage_bucket.bucket.name}/${google_storage_bucket_object.document.name}"
  metadata = {
    category = "storage"
  }
}
