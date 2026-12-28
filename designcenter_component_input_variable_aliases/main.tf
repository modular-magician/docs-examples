resource "google_design_center_application_template" "composite" {
  project                 = "my-project-name"
  location                = "us-central1"
  space                   = "my-space"
  application_template_id = "example-composite-template-${local.name_suffix}"
  composition_type        = "COMPOSITE"
}

resource "google_design_center_component" "example" {
  project                      = "my-project-name"
  location                     = "us-central1"
  space                        = "my-space"
  application_template         = google_design_center_application_template.composite.application_template_id
  component_id                 = "example-aliased-component-${local.name_suffix}"
  display_name                 = "Example Aliased Component"
  shared_template_revision_uri = "projects/gcpdesigncenter/locations/us-central1/spaces/googlespace/sharedTemplates/1b5e09c8-780f-484e-b8ed-c7178f4e4342/revisions/r-24"

  input_variable_aliases {
    variable = "service_name"
    alias    = "custom_service_name"
  }
}
