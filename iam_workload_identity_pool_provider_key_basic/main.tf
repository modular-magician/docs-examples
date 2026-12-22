resource "google_iam_workload_identity_pool" "pool" {
  workload_identity_pool_id = "example-pool-${local.name_suffix}"
}

resource "google_iam_workload_identity_pool_provider" "provider" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.pool.workload_identity_pool_id
  workload_identity_pool_provider_id = "example-prvdr-${local.name_suffix}"
  attribute_mapping = {
    "google.subject" = "assertion.sub"
  }
  saml {
    idp_metadata_xml = file("test-fixtures/metadata.xml")
  }
}

resource "google_iam_workload_identity_pool_provider_key" "example" {
  workload_identity_pool_id              = google_iam_workload_identity_pool.pool.workload_identity_pool_id
  workload_identity_pool_provider_id     = google_iam_workload_identity_pool_provider.provider.workload_identity_pool_provider_id
  workload_identity_pool_provider_key_id = "example-key-${local.name_suffix}"
  key_data {
    key_spec = "RSA_2048"
  }
  use = "ENCRYPTION"
}
