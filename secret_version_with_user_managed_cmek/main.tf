data "google_project" "project" {}

resource "google_kms_crypto_key_iam_member" "kms-secret-binding" {
  crypto_key_id = "kms-key-${local.name_suffix}"
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@gcp-sa-secretmanager.iam.gserviceaccount.com"
}

resource "google_secret_manager_secret" "secret-user-managed-cmek" {
  secret_id = "secret-version-user-managed-cmek-${local.name_suffix}"

  replication {
    user_managed {
      replicas {
        location = "us-central1"
        customer_managed_encryption {
          kms_key_name = "kms-key-${local.name_suffix}"
        }
      }
    }
  }

  depends_on = [google_kms_crypto_key_iam_member.kms-secret-binding]
}

resource "google_secret_manager_secret_version" "secret-version-user-managed-cmek" {
  secret = google_secret_manager_secret.secret-user-managed-cmek.id

  secret_data = "secret-data-${local.name_suffix}"
}
