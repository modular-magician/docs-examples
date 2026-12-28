resource "google_monitoring_dashboard" "dashboard" {
  dashboard_json = jsonencode({
    displayName = "my-dashboard-${local.name_suffix}"
    gridLayout = {
      widgets = [
        {
          blank = {}
        }
      ]
    }
  })
}

resource "google_observability_report" "primary" {
  location  = "global"
  report_id = "my-report-${local.name_suffix}"
  dashboard = google_monitoring_dashboard.dashboard.id
}
