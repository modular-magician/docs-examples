data "google_project" "project" {}

resource "google_kms_crypto_key_iam_member" "kms-secret-binding" {
  crypto_key_id = "kms-key-${local.name_suffix}"
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@gcp-sa-secretmanager.iam.gserviceaccount.com"
}

resource "google_secret_manager_secret" "secret-automatic-cmek" {
  secret_id = "secret-version-auto-cmek-${local.name_suffix}"

  replication {
    auto {
      customer_managed_encryption {
        kms_key_name = "kms-key-${local.name_suffix}"
      }
    }
  }

  depends_on = [google_kms_crypto_key_iam_member.kms-secret-binding]
}

resource "google_secret_manager_secret_version" "secret-version-automatic-cmek" {
  secret = google_secret_manager_secret.secret-automatic-cmek.id

  secret_data = "secret-data-${local.name_suffix}"
}
