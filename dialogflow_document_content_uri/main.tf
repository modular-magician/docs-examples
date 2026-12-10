resource "google_dialogflow_document" "default" {
  location           = "global"
  knowledge_base     = "example-knowledge-base-id"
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
