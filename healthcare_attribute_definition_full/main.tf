resource "google_healthcare_dataset" "dataset" {
  location = "us-central1"
  name     = "my-dataset-${local.name_suffix}"
}

resource "google_healthcare_consent_store" "consent_store" {
  dataset = google_healthcare_dataset.dataset.id
  name    = "my-consent-store-${local.name_suffix}"
}

resource "google_healthcare_attribute_definition" "default" {
  consent_store              = google_healthcare_consent_store.consent_store.id
  attribute_definition_id    = "my_full_attr_def-${local.name_suffix}"
  description                = "Whether the data is identifiable"
  category                   = "RESOURCE"
  allowed_values             = ["identifiable", "deidentified"]
  consent_default_values     = ["identifiable"]
  data_mapping_default_value = "identifiable"
}
