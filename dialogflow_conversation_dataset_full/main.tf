resource "google_dialogflow_conversation_dataset" "default" {
  location     = "global"
  display_name = "dialogflow-dataset-full-${local.name_suffix}"
  description  = "A sample conversation dataset for model training."
}
