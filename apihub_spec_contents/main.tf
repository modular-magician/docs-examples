resource "google_apihub_spec" "default" {
  location     = "us-central1"
  api          = "example-api"
  version      = "example-version"
  spec_id      = "example-openapi-spec-${local.name_suffix}"
  display_name = "Example OpenAPI Spec"
  parsing_mode = "STRICT"

  spec_type {
    enum_values {
      values {
        id = "openapi"
      }
    }
  }

  contents {
    mime_type = "application/yaml"
    contents = base64encode(<<-EOF
      openapi: 3.0.0
      info:
        title: Example API
        version: 1.0.0
        description: Initial example OpenAPI specification
        contact:
          name: API Team
          email: api-team@example.com
      externalDocs:
        url: https://example.com/docs/v1
      paths: {}
    EOF
    )
  }
}
