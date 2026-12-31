resource "google_firebase_data_connect_service" "default" {
  location        = "us-central1"
  service_id      = "fdc-connector-full-${local.name_suffix}"
  deletion_policy = "DEFAULT"
}

resource "google_firebase_data_connect_schema" "default" {
  location  = google_firebase_data_connect_service.default.location
  service   = google_firebase_data_connect_service.default.service_id
  schema_id = "main"

  datasources {
    postgresql {}
  }

  source {
    files {
      path    = "schema.gql"
      content = <<-EOT
        type Item @table {
          id: UUID! @default(expr: "uuidV4()")
          title: String!
        }
      EOT
    }
  }
}

resource "google_firebase_data_connect_connector" "default" {
  location     = google_firebase_data_connect_service.default.location
  service      = google_firebase_data_connect_service.default.service_id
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

  depends_on = [google_firebase_data_connect_schema.default]
}
