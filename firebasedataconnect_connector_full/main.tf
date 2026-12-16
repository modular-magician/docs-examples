resource "google_firebase_data_connect_connector" "default" {
  location     = "us-central1"
  service      = "my-service"
  connector_id = "example-connector-full-${local.name_suffix}"
  display_name = "My Connector"

  labels = {
    env  = "dev"
    team = "backend"
  }

  annotations = {
    note  = "initial"
    owner = "team-a"
  }

  client_cache {
    entity_id_included        = true
    strict_validation_enabled = true
  }

  source {
    files {
      path    = "queries.gql"
      content = "query ListItems @auth(level: PUBLIC) { items { id title } }"
    }
  }
}
