resource "google_developer_connect_connection" "my-connection" {
  location      = "us-central1"
  connection_id = "my-connection-${local.name_suffix}"

  github_config {
    github_app = "DEVELOPER_CONNECT"
  }

  git_proxy_config {
    enabled = true
  }
}
