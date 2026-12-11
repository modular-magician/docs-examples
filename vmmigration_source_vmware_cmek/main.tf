data "google_project" "project" {}

resource "google_kms_crypto_key_iam_member" "kms_iam" {
  crypto_key_id = "my-kms-key-${local.name_suffix}"
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@gcp-sa-vmmigration.iam.gserviceaccount.com"
}

resource "google_vmmigration_source" "default" {
  location  = "us-central1"
  source_id = "my-vmware-cmek-source-${local.name_suffix}"

  encryption {
    kms_key = "my-kms-key-${local.name_suffix}"
  }

  vmware {
    username   = "vcenter-user"
    password   = "secret-password"
    vcenter_ip = "192.0.2.10"
  }

  depends_on = [google_kms_crypto_key_iam_member.kms_iam]
}
