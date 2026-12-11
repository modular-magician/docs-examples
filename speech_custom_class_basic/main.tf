resource "google_speech_custom_class" "basic_custom_class" {
  location        = "global"
  custom_class_id = "custom-class-${local.name_suffix}"

  items {
    value = "alpha"
  }

  items {
    value = "beta"
  }
}
