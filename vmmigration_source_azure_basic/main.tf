resource "google_vmmigration_source" "default" {
  location  = "us-central1"
  source_id = "my-azure-source-${local.name_suffix}"

  azure {
    subscription_id = "00000000-0000-0000-0000-000000000001"
    azure_location  = "eastus"

    client_secret_creds {
      tenant_id     = "00000000-0000-0000-0000-000000000002"
      client_id     = "00000000-0000-0000-0000-000000000003"
      client_secret = "initial-azure-secret"
    }

    migration_resources_user_tags = {
      team = "infra"
    }
  }
}
