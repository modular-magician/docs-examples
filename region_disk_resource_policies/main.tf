data "google_project" "project" {
}

resource "google_compute_resource_policy" "policy" {
  name   = "my-resource-policy-${local.name_suffix}"
  region = "us-central1"
  snapshot_schedule_policy {
    schedule {
      daily_schedule {
        days_in_cycle = 1
        start_time    = "04:00"
      }
    }
  }
}

resource "google_tags_tag_key" "tag_key" {
  parent     = "projects/${data.google_project.project.project_id}"
  short_name = "my-tag-key-${local.name_suffix}"
}

resource "google_tags_tag_value" "tag_value" {
  parent     = google_tags_tag_key.tag_key.id
  short_name = "my-tag-value-${local.name_suffix}"
}

resource "google_compute_region_disk" "regiondisk" {
  name              = "my-region-disk-${local.name_suffix}"
  type              = "pd-balanced"
  region            = "us-central1"
  size              = 200
  replica_zones     = ["us-central1-a", "us-central1-f"]
  architecture      = "X86_64"
  license_codes     = ["2147286739765738111"]
  resource_policies = [google_compute_resource_policy.policy.self_link]

  params {
    resource_manager_tags = {
      (google_tags_tag_key.tag_key.id) = (google_tags_tag_value.tag_value.id)
    }
  }
}
