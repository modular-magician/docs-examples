data "google_project" "project" {}

resource "google_fault_injection_testing_validation" "default" {
  location      = "us-central1"
  validation_id = "validation-${local.name_suffix}"
  display_name  = "Cloud SQL Failover Validation"
  description   = "Dry run validation for Cloud SQL failover"

  action {
    cloud_sql_failover {
      instance = "projects/${data.google_project.project.project_id}/instances/my-sql-instance"
    }
  }
}
