resource "google_database_migration_service_conversion_workspace" "default" {
  conversion_workspace_id = "my-conversion-workspace-${local.name_suffix}"
  location                = "us-central1"

  source {
    engine  = "ORACLE"
    version = "12.c.1"
  }

  destination {
    engine  = "POSTGRESQL"
    version = "14"
  }
}
