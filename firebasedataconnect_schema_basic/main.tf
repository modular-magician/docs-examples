resource "google_firebase_data_connect_service" "default" {
  location        = "us-central1"
  service_id      = "fdc-schema-basic-${local.name_suffix}"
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
        type Foo @table {
          id: UUID! @default(expr: "uuidV4()")
          content: String!
        }
      EOT
    }
  }
}
