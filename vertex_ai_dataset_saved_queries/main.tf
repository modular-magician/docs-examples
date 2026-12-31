resource "google_vertex_ai_dataset" "dataset" {
  display_name        = "terraform-saved-queries-${local.name_suffix}"
  metadata_schema_uri = "gs://google-cloud-aiplatform/schema/dataset/metadata/image_1.0.0.yaml"
  region              = "us-central1"

  saved_queries {
    display_name = "classification-query"
    problem_type = "IMAGE_CLASSIFICATION_SINGLE_LABEL"
  }
}
