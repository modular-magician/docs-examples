resource "google_vertex_ai_feature_group" "feature_group" {
  name               = "example_feature_group_full-${local.name_suffix}"
  description        = "A sample feature group with all fields"
  region             = "us-central1"
  service_agent_type = "SERVICE_AGENT_TYPE_PROJECT"
  labels = {
    label-one = "value-one"
  }
  big_query {
    big_query_source {
      input_uri = "bq://${google_bigquery_table.sample_table.project}.${google_bigquery_table.sample_table.dataset_id}.${google_bigquery_table.sample_table.table_id}"
    }
    entity_id_columns  = ["feature_id"]
    dense              = true
    static_data_source = false
    time_series {
      timestamp_column = "custom_timestamp"
    }
  }
}

resource "google_bigquery_dataset" "sample_dataset" {
  dataset_id    = "job_load_full-${local.name_suffix}_dataset"
  friendly_name = "test"
  description   = "This is a test description"
  location      = "US"
}

resource "google_bigquery_table" "sample_table" {
  deletion_protection = false
  dataset_id          = google_bigquery_dataset.sample_dataset.dataset_id
  table_id            = "job_load_full-${local.name_suffix}_table"

  schema = <<EOF
[
    {
        "name": "feature_id",
        "type": "STRING",
        "mode": "NULLABLE"
    },
    {
        "name": "feature_timestamp",
        "type": "TIMESTAMP",
        "mode": "NULLABLE"
    },
    {
        "name": "custom_timestamp",
        "type": "TIMESTAMP",
        "mode": "NULLABLE"
    }
]
EOF
}
