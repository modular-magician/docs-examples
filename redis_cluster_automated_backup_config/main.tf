resource "google_redis_cluster" "cluster-abc" {
  name                        = "abc-cluster-${local.name_suffix}"
  shard_count                 = 1
  node_type                   = "REDIS_SHARED_CORE_NANO"
  region                      = "northamerica-south1"
  deletion_protection_enabled = false

  automated_backup_config {
    automated_backup_mode = "ENABLED"
    retention             = "259200s"
    fixed_frequency_schedule {
      start_time {
        hours = 20
      }
    }
  }
}
