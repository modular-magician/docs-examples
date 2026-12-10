resource "google_dialogflow_document" "default" {
  location        = "us-central1"
  knowledge_base  = "example-knowledge-base-id"
  display_name    = "basic-document-${local.name_suffix}"
  mime_type       = "text/plain"
  knowledge_types = ["EXTRACTIVE_QA"]
  raw_content     = base64encode("Dialogflow knowledge base document content.")
}
