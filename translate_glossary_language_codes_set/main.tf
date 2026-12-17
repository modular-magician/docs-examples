resource "google_storage_bucket" "default" {
  name                        = "my-glossary-set-bucket-${local.name_suffix}"
  location                    = "US"
  uniform_bucket_level_access = true
  force_destroy               = true
}

resource "google_storage_bucket_object" "default" {
  name    = "glossary.csv"
  bucket  = google_storage_bucket.default.name
  content = "en,es\nhello,hola\n"
}

resource "google_translate_glossary" "default" {
  glossary_id = "my-glossary-set-${local.name_suffix}"
  location    = "us-central1"

  language_codes_set {
    language_codes = ["en", "es"]
  }

  input_config {
    gcs_source {
      input_uri = "gs://${google_storage_bucket.default.name}/${google_storage_bucket_object.default.name}"
    }
  }
}
