resource "google_secure_source_manager_instance" "instance" {
  location        = "us-central1"
  instance_id     = "my-instance-${local.name_suffix}"
  deletion_policy = "DELETE"
}

resource "google_developer_connect_connection" "my-connection" {
  location      = google_secure_source_manager_instance.instance.location
  connection_id = "my-connection-${local.name_suffix}"

  secure_source_manager_instance_config {
    instance = google_secure_source_manager_instance.instance.name
  }
}
