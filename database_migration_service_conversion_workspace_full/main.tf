resource "google_database_migration_service_conversion_workspace" "default" {
  conversion_workspace_id = "my-conversion-workspace-full-${local.name_suffix}"
  location                = "us-central1"
  display_name            = "My Conversion Workspace"

  source {
    engine  = "ORACLE"
    version = "12.c.1"
  }

  destination {
    engine  = "POSTGRESQL"
    version = "14"
  }

  source_provider      = "RDS"
  destination_provider = "ALLOYDB"

  global_settings = {
    skip_triggers             = "false"
    ignore_non_table_synonyms = "true"
  }
}
