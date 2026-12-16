resource "google_firebase_data_connect_connector" "default" {
  location     = "us-central1"
  service      = "my-service"
  connector_id = "example-connector-${local.name_suffix}"

  source {
    files {
      path    = "queries.gql"
      content = "query ListItems @auth(level: PUBLIC) { items { id title } }"
    }
  }
}
