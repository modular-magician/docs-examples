resource "google_fault_injection_testing_experiment_template" "default" {
  location               = "us-central1"
  experiment_template_id = "gce-template-${local.name_suffix}"
  display_name           = "GCE Fail Compute Template"
  duration               = "3600s"

  action {
    gce_fail_compute {
      location = "us-central1-a"
    }
  }
}
