resource "google_saas_runtime_saas" "example_saas" {
  saas_id  = "example-saas-${local.name_suffix}"
  location = "global"

  locations {
    name = "us-central1"
  }
}

resource "google_saas_runtime_unit_kind" "example_unitkind" {
  location     = "global"
  unit_kind_id = "example-unitkind-${local.name_suffix}"
  saas         = google_saas_runtime_saas.example_saas.id
}

resource "google_saas_runtime_release" "example_release" {
  location   = "global"
  release_id = "example-release-${local.name_suffix}"
  unit_kind  = google_saas_runtime_unit_kind.example_unitkind.id
}

resource "google_saas_runtime_rollout_kind" "example_rolloutkind" {
  location                       = "global"
  rollout_kind_id                = "example-rolloutkind-${local.name_suffix}"
  unit_kind                      = google_saas_runtime_unit_kind.example_unitkind.id
  rollout_orchestration_strategy = "Google.Cloud.Simple.OneLocationAtATime"
  update_unit_kind_strategy      = "UPDATE_UNIT_KIND_STRATEGY_NEVER"
}

resource "google_saas_runtime_rollout" "example" {
  location     = "global"
  rollout_id   = "example-rollout-${local.name_suffix}"
  rollout_kind = google_saas_runtime_rollout_kind.example_rolloutkind.id
  release      = google_saas_runtime_release.example_release.id
}
