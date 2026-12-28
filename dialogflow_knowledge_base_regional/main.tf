resource "google_dialogflow_knowledge_base" "regional" {
  location        = "us-central1"
  display_name    = "regional-knowledge-base-${local.name_suffix}"
  language_code   = "en-US"
  deletion_policy = "FORCE"
}
