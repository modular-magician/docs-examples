resource "google_database_migration_service_conversion_workspace" "workspace" {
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

resource "google_database_migration_service_mapping_rule" "default" {
  location                = google_database_migration_service_conversion_workspace.workspace.location
  conversion_workspace_id = google_database_migration_service_conversion_workspace.workspace.conversion_workspace_id
  mapping_rule_id         = "my-full-mapping-rule-${local.name_suffix}"
  display_name            = "Rename table rule"
  state                   = "DISABLED"
  rule_scope              = "DATABASE_ENTITY_TYPE_TABLE"
  rule_order              = 2

  filter {
    entities = ["my_schema.source_table"]
  }

  single_entity_rename {
    new_name = "renamed_table"
  }
}
