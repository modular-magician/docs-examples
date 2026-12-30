resource "google_apihub_deployment" "default" {
  location      = "us-central1"
  deployment_id = "example-deployment-${local.name_suffix}"
  display_name  = "Example Deployment"
  resource_uri  = "organizations/example-org/environments/dev/apis/example-deployment-${local.name_suffix}"
  endpoints     = ["https://example.com/api"]

  deployment_type {
    enum_values {
      values {
        id = "apigee"
      }
    }
  }
}
