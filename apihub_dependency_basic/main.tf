resource "google_apihub_dependency" "default" {
  location      = "us-central1"
  dependency_id = "example-dependency-basic-${local.name_suffix}"

  consumer {
    external_api_resource_name = "projects/my-project/locations/us-central1/externalApis/my-external-api"
  }

  supplier {
    operation_resource_name = "projects/my-project/locations/us-central1/apis/my-api/versions/my-version/operations/my-operation"
  }
}
