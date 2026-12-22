resource "google_compute_resource_policy" "weekly" {
  name   = "gce-policy-${local.name_suffix}"
  region = "us-central1"
  snapshot_schedule_policy {
    schedule {
      weekly_schedule {
        day_of_weeks {
          day        = "MONDAY"
          start_time = "04:00"
        }
      }
    }
  }
}
