resource "google_speech_custom_class" "regional_custom_class" {
  location        = "us"
  custom_class_id = "regional-class-${local.name_suffix}"

  items {
    value = "alpha"
  }
}
