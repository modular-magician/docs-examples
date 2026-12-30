resource "google_container_analysis_regional_note" "note" {
  location = "us-central1"
  note_id  = "regional-attestor-note-${local.name_suffix}"

  attestation {
    hint {
      human_readable_name = "Attestor Note"
    }
  }
}
