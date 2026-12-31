resource "google_dialogflow_knowledge_base" "kb" {
  location     = "global"
  display_name = "public-url-knowledge-base-${local.name_suffix}"
}

resource "google_dialogflow_document" "default" {
  knowledge_base     = google_dialogflow_knowledge_base.kb.knowledge_base_id
  display_name       = "public-url-document-${local.name_suffix}"
  mime_type          = "text/html"
  knowledge_types    = ["FAQ"]
  content_uri        = "https://cloud.google.com/storage/docs/faq"
  enable_auto_reload = true
  metadata = {
    category = "storage"
    type     = "faq"
  }
}
