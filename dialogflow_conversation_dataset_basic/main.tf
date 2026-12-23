resource "google_dialogflow_conversation_dataset" "default" {
  location     = "us-central1"
  display_name = "dialogflow-dataset-${local.name_suffix}"
}
