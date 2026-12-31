resource "google_model_armor_floorsetting" "floorsetting-basic" {
  parent      = "projects/my-project-name"
  location    = "global"

  filter_config {

  }
}
