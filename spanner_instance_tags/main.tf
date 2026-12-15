resource "google_spanner_instance" "example" {
  name             = "tags-inst-${local.name_suffix}"
  config           = "regional-us-central1"
  display_name     = "Spanner Tags Instance"
  processing_units = 100
  edition          = "ENTERPRISE"
  tags = {
    (data.google_tags_tag_key.tag_key.namespaced_name) = data.google_tags_tag_value.tag_value.short_name
  }
}

data "google_project" "project" {}

data "google_tags_tag_key" "tag_key" {
  parent     = data.google_project.project.id
  short_name = "tag_key-${local.name_suffix}"
}

data "google_tags_tag_value" "tag_value" {
  parent     = data.google_tags_tag_key.tag_key.id
  short_name = "tag_value-${local.name_suffix}"
}
