resource "google_bigquery_dataset" "test" {
  dataset_id = "dataset_id-${local.name_suffix}"
}

resource "google_bigquery_routine" "aggregate_function" {
  dataset_id      = google_bigquery_dataset.test.dataset_id
  routine_id      = "routine_id-${local.name_suffix}"
  routine_type    = "AGGREGATE_FUNCTION"
  language        = "SQL"
  definition_body = "SUM(x) + y"
  arguments {
    name      = "x"
    data_type = "{\"typeKind\" :  \"INT64\"}"
  }
  arguments {
    name         = "y"
    data_type    = "{\"typeKind\" :  \"INT64\"}"
    is_aggregate = false
  }
  return_type = "{\"typeKind\" :  \"INT64\"}"
}
