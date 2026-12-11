data "google_project" "project" {}

resource "google_fault_injection_testing_experiment_template" "default" {
  location               = "us-central1"
  experiment_template_id = "l7lb-template-${local.name_suffix}"
  display_name           = "L7 LB HTTP Fault Template"
  duration               = "3600s"

  action {
    l7_lb_http_fault {
      forwarding_rule = "projects/${data.google_project.project.project_id}/global/forwardingRules/my-forwarding-rule"
      backend_service = "projects/${data.google_project.project.project_id}/global/backendServices/my-backend-service"

      abort {
        status_code = 503
        percentage  = 50
      }
    }
  }
}
