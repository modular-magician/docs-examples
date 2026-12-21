resource "google_translate_adaptive_mt_dataset" "default" {
  name                 = "my-adaptive-mt-dataset-${local.name_suffix}"
  location             = "us-central1"
  display_name         = "my_adaptive_mt_dataset"
  source_language_code = "en"
  target_language_code = "es"
}
