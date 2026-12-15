resource "google_network_connectivity_service_connection_token" "default" {
  name     = "my-service-connection-token-${local.name_suffix}"
  location = "us-central1"
}
