resource "google_storage_bucket" "bucket" {
  name     = "appengine-static-content-${local.name_suffix}"
  location = "US"
}

resource "google_storage_bucket_object" "object" {
  name   = "hello-world.zip"
  bucket = google_storage_bucket.bucket.name
  source = "../../test-fixtures/hello-world.zip"
}

resource "google_app_engine_standard_app_version" "app" {
  version_id                = "v1"
  service                   = "labeledapp-${local.name_suffix}"
  delete_service_on_destroy = true

  runtime = "nodejs22"
  entrypoint {
    shell = "node ./app.js"
  }
  deployment {
    zip {
      source_url = "https://storage.googleapis.com/${google_storage_bucket.bucket.name}/${google_storage_bucket_object.object.name}"
    }
  }
  env_variables = {
    port = "8080"
  }
}

resource "google_app_engine_service_labels" "labels" {
  service = google_app_engine_standard_app_version.app.service
  labels = {
    env  = "prod"
    team = "core"
  }
}
