resource "google_gemini_repository_group" "example" {
  location = "us-central1"
  code_repository_index = "example-cri-${local.name_suffix}"
  repository_group_id = "example-repository-group-${local.name_suffix}"
  repositories {
    resource = "projects/example-project/locations/us-central1/connections/example-connection/gitRepositoryLinks/example-repo-${local.name_suffix}"
    branch_pattern = "main"
  }
  labels = {"label1": "value1"}
}
