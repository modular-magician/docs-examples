resource "google_model_armor_floorsetting" "floorsetting-integrated-metadata" {
  location    = "global"
  parent      = "projects/my-project-name"

  filter_config {

  }

  enable_floor_setting_enforcement = false

  integrated_services = ["AI_PLATFORM"]

  ai_platform_floor_setting {
    inspect_only            = true
    enable_cloud_logging    = true
  }

  floor_setting_metadata {
    multi_language_detection {
      enable_multi_language_detection = false
    }
  }
}
