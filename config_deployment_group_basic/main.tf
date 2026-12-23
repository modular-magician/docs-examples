resource "google_config_deployment_group" "default" {
  deployment_group_id = "my-deployment-group-${local.name_suffix}"
  location            = "us-central1"

  deployment_units {
    id = "unit-1"
  }

  deployment_units {
    id           = "unit-2"
    dependencies = ["unit-1"]
  }
}
