data "google_project" "project" {}

resource "google_compute_network" "default" {
  name = "alloydb-cluster-tags-${local.name_suffix}"
}

resource "google_tags_tag_key" "tag_key" {
  parent     = "projects/${data.google_project.project.number}"
  short_name = "alloydb_tag_key-${local.name_suffix}"
}

resource "google_tags_tag_value" "tag_value" {
  parent     = "tagKeys/${google_tags_tag_key.tag_key.name}"
  short_name = "alloydb_tag_value-${local.name_suffix}"
}

resource "google_alloydb_cluster" "default" {
  cluster_id = "alloydb-cluster-tags-${local.name_suffix}"
  location   = "us-east1"
  network_config {
    network = google_compute_network.default.id
  }

  tags = {
    "${data.google_project.project.project_id}/${google_tags_tag_key.tag_key.short_name}" = google_tags_tag_value.tag_value.short_name
  }

  deletion_protection = false
}
