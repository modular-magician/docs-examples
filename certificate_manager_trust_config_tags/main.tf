data "google_project" "project" {}

data "google_tags_tag_key" "tag_key" {
  parent     = data.google_project.project.id
  short_name = "tag_key-${local.name_suffix}"
}

data "google_tags_tag_value" "tag_value" {
  parent     = data.google_tags_tag_key.tag_key.id
  short_name = "tag_value-${local.name_suffix}"
}

resource "google_certificate_manager_trust_config" "default" {
  name        = "trust-config-${local.name_suffix}"
  description = "sample description for the trust config with tags"
  location    = "us-central1"

  trust_stores {
    trust_anchors {
      pem_certificate = file("../../test-fixtures/cert.pem")
    }
  }

  tags = {
    (data.google_tags_tag_key.tag_key.namespaced_name) = data.google_tags_tag_value.tag_value.short_name
  }
}
