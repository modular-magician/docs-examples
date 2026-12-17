resource "google_bigquery_dataset" "source" {
  dataset_id  = "source_dataset-${local.name_suffix}"
  description = "Source dataset for linked dataset"
  location    = "US"
}

resource "google_bigquery_dataset" "linked_dataset" {
  dataset_id  = "linked_dataset-${local.name_suffix}"
  description = "A linked dataset"
  location    = "US"

  linked_dataset_source {
    source_dataset {
      dataset_id = google_bigquery_dataset.source.dataset_id
      project_id = google_bigquery_dataset.source.project
    }
  }
}
