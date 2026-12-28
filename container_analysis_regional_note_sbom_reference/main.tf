resource "google_container_analysis_regional_note" "note" {
  location = "us-central1"
  note_id  = "regional-sbom-note-${local.name_suffix}"

  sbom_reference {
    format  = "spdx"
    version = "2.3"
  }
}
