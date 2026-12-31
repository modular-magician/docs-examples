resource "google_apihub_api_operation" "default" {
  location         = "us-central1"
  api              = "my-api"
  version          = "my-version"
  api_operation_id = "example-operation-${local.name_suffix}"

  details {
    http_operation {
      path {
        path = "/v1/pets-${local.name_suffix}"
      }
      method = "GET"
    }
  }
}
