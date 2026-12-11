resource "google_dialogflow_knowledge_base" "basic" {
  location     = "global"
  display_name = "basic-knowledge-base-${local.name_suffix}"
}
