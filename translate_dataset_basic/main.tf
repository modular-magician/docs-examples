resource "google_translate_dataset" "default" {
  location             = "us-central1"
  display_name         = "my_dataset-${local.name_suffix}"
  source_language_code = "en"
  target_language_code = "es"
}
