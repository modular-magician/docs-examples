resource "google_dialogflow_knowledge_base" "kb" {
  location     = "us-central1"
  display_name = "basic-knowledge-base-${local.name_suffix}"
}

resource "google_dialogflow_regional_document" "default" {
  location        = "us-central1"
  knowledge_base  = google_dialogflow_knowledge_base.kb.knowledge_base_id
  display_name    = "basic-document-${local.name_suffix}"
  mime_type       = "text/plain"
  knowledge_types = ["EXTRACTIVE_QA"]
  raw_content     = base64encode("Dialogflow knowledge base document content.")
}
