resource "google_container_analysis_regional_note" "note" {
  location = "us-central1"
  note_id  = "regional-build-note-${local.name_suffix}"

  build {
    builder_version = "1.0.0"
  }
}
