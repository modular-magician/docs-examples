resource "google_translate_glossary_entry" "default" {
  location    = "us-central1"
  glossary    = "my-terms-set-glossary"
  description = "An equivalent term set glossary entry"

  terms_set {
    terms {
      language_code = "en"
      text          = "good morning"
    }
    terms {
      language_code = "es"
      text          = "buenos dias"
    }
  }
}
