resource "google_storage_bucket" "bucket" {
  name                        = "tf-sample-bucket-${local.name_suffix}"
  location                    = "us-central1"
  uniform_bucket_level_access = true
  force_destroy               = true
}

resource "google_storage_batch_operations_job" "tf-job" {
  job_id = "tf-job-${local.name_suffix}"
  bucket_list {
    buckets {
      bucket = google_storage_bucket.bucket.name
      prefix_list {
        included_object_prefixes = [
          "bkt"
        ]
      }
    }
  }
  update_object_custom_context {
    custom_context_updates {
      updates {
        key   = "context-key"
        value = "context-value"
      }
    }
  }
  delete_protection = false
}
