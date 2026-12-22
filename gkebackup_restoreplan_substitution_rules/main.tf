resource "google_gke_backup_backup_plan" "basic" {
  name = "sub-rules-${local.name_suffix}"
  cluster = "projects/my-project-name/locations/us-east1/clusters/sub-rules-cluster-${local.name_suffix}"
  location = "us-east1"
  backup_config {
    include_volume_data = true
    include_secrets = true
    all_namespaces = true
  }
}

resource "google_gke_backup_restore_plan" "substitution_rules" {
  name = "sub-rules-${local.name_suffix}-rp"
  location = "us-east1"
  backup_plan = google_gke_backup_backup_plan.basic.id
  cluster = "projects/my-project-name/locations/us-east1/clusters/sub-rules-cluster-${local.name_suffix}"
  restore_config {
    all_namespaces = true
    namespaced_resource_restore_mode = "FAIL_ON_CONFLICT"
    volume_data_restore_policy = "REUSE_VOLUME_HANDLE_FROM_BACKUP"
    cluster_resource_restore_scope {
      no_group_kinds = true
    }
    substitution_rules {
      target_namespaces = ["ns1", "ns2"]
      target_group_kinds {
        resource_group = "apps"
        resource_kind = "Deployment"
      }
      target_json_path = ".spec.template.spec.containers[*].image"
      original_value_pattern = "^nginx:.*$"
      new_value = "nginx:1.25"
    }
  }
}
