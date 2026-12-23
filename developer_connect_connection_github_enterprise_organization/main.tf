resource "google_developer_connect_connection" "my-connection" {
  location      = "us-central1"
  connection_id = "my-connection-${local.name_suffix}"

  github_enterprise_config {
    host_uri     = "https://ghe.proctor-staging-test.com"
    organization = "test-org"
  }
}
