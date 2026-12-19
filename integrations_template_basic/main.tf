resource "google_integrations_template" "example" {
  location     = "us-east4"
  display_name = "template-${local.name_suffix}"
  categories   = ["UTILITY"]
  visibility   = "PRIVATE"

  template_bundle {
    integration_version_template {
      integration_version = jsonencode({
        description = "Basic template integration version"
      })
    }
  }
}
