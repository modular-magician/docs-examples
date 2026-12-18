resource "google_vmmigration_target_project" "default" {
  target_project_id = "my-target-project-${local.name_suffix}"
  target_project    = "my-target-${local.name_suffix}"
  description       = "Target project for VM migration"
}
