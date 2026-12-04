resource "google_translate_glossary_entry" "default" {
  location = "us-central1"
  glossary = "my-glossary"

  terms_pair {
    source_term {
      language_code = "en"
      text          = "good morning"
    }
    target_term {
      language_code = "es"
      text          = "buenos dias"
    }
  }
}
