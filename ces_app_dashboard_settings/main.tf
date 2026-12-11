resource "google_ces_app" "ces_app_dashboard_settings" {
  app_id       = "app-id-${local.name_suffix}"
  location     = "us"
  display_name = "my-app-dashboard-settings-${local.name_suffix}"

  time_zone_settings {
    time_zone = "America/Los_Angeles"
  }

  dashboard_settings {
    default_dashboard = "projects/fake-project/locations/us/dashboards/example-dashboard"
  }
}
