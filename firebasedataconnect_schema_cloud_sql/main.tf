resource "google_firebase_data_connect_service" "default" {
  location        = "us-central1"
  service_id      = "fdc-schema-sql-${local.name_suffix}"
  deletion_policy = "DEFAULT"
}

resource "google_sql_database_instance" "primary" {
  name                = "fdc-pg-1-${local.name_suffix}"
  region              = "us-central1"
  database_version    = "POSTGRES_15"
  deletion_protection = false

  settings {
    tier = "db-f1-micro"
    database_flags {
      name  = "cloudsql.iam_authentication"
      value = "on"
    }
  }
}

resource "google_sql_database_instance" "secondary" {
  name                = "fdc-pg-2-${local.name_suffix}"
  region              = "us-central1"
  database_version    = "POSTGRES_15"
  deletion_protection = false

  settings {
    tier = "db-f1-micro"
    database_flags {
      name  = "cloudsql.iam_authentication"
      value = "on"
    }
  }
}

resource "google_firebase_data_connect_schema" "default" {
  location     = google_firebase_data_connect_service.default.location
  service      = google_firebase_data_connect_service.default.service_id
  schema_id    = "main"
  display_name = "Initial Schema"

  labels = {
    env = "dev"
  }

  annotations = {
    key1 = "value1"
  }

  datasources {
    postgresql {
      database         = "fdcdb"
      schema           = "public"
      schema_migration = "MIGRATE_COMPATIBLE"
      cloud_sql {
        instance = "projects/${google_sql_database_instance.primary.project}/locations/${google_sql_database_instance.primary.region}/instances/${google_sql_database_instance.primary.name}"
      }
    }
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
