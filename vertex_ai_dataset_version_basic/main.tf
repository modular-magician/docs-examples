resource "google_vertex_ai_dataset" "dataset" {
  display_name        = "my-prompt-dataset-${local.name_suffix}"
  metadata_schema_uri = "gs://google-cloud-aiplatform/schema/dataset/metadata/text_prompt_1.0.0.yaml"
  model_reference     = "gemini-3.5-flash"
  region              = "us-central1"
  metadata = jsonencode({
    promptType = "multimodal_freeform"
    promptApiSchema = {
      apiSchemaVersion = "1.0.0"
      multimodalPrompt = {
        promptMessage = {
          model = "gemini-3.5-flash"
          contents = [
            {
              role = "user"
              parts = [
                {
                  text = "This is the test prompt content."
                }
              ]
            }
          ]
        }
      }
    }
  })
}

resource "google_vertex_ai_dataset_version" "dataset_version" {
  region       = "us-central1"
  dataset      = basename(google_vertex_ai_dataset.dataset.name)
  display_name = "my-dataset-version"
}
