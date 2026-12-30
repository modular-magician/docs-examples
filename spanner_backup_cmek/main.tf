resource "google_spanner_instance" "main" {
  name         = "sp-inst-${local.name_suffix}"
  config       = "regional-us-central1"
  display_name = "main-instance"
  num_nodes    = 1
}

resource "google_spanner_database" "database" {
  instance = google_spanner_instance.main.name
  name     = "sp-db-${local.name_suffix}"
  ddl = [
    "CREATE TABLE t1 (t1 INT64 NOT NULL,) PRIMARY KEY(t1)",
  ]
  deletion_protection = false
}

resource "google_spanner_backup" "backup" {
  backup_id   = "sp-bkp-${local.name_suffix}"
  instance    = google_spanner_instance.main.name
  database    = "projects/${google_spanner_database.database.project}/instances/${google_spanner_database.database.instance}/databases/${google_spanner_database.database.name}"
  expire_time = "2027-01-01T00:00:00Z"

  encryption_config {
    encryption_type = "CUSTOMER_MANAGED_ENCRYPTION"
    kms_key_name    = "projects/my-project/locations/us-central1/keyRings/my-keyring/cryptoKeys/my-key"
  }
}
