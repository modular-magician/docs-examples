data "google_project" "project" {}

resource "google_fault_injection_testing_experiment_template" "default" {
  location               = "us-central1"
  experiment_template_id = "template-${local.name_suffix}"
  display_name           = "My Experiment Template"
  description            = "Fail over the primary Cloud SQL instance"
  duration               = "3600s"

  action {
    cloud_sql_failover {
      instance = "projects/${data.google_project.project.project_id}/instances/my-sql-instance"
    }
  }
}
