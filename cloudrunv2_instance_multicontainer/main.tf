resource "google_cloud_run_v2_instance" "default" {
  name     = "cloudrun-instance-${local.name_suffix}"
  location = "us-west4"

  containers {
    name       = "hello-1"
    image      = "us-docker.pkg.dev/cloudrun/container/hello"
    depends_on = ["hello-2"]
    ports {
      container_port = 8080
    }
    resources {
      limits = {
        cpu    = "1"
        memory = "512Mi"
      }
      startup_cpu_boost = true
    }
    readiness_probe {
      timeout_seconds   = 1
      period_seconds    = 5
      failure_threshold = 3
      http_get {
        path = "/"
        port = 8080
      }
    }
  }
  containers {
    name  = "hello-2"
    image = "us-docker.pkg.dev/cloudrun/container/hello"
    env {
      name  = "PORT"
      value = "8081"
    }
    startup_probe {
      http_get {
        path = "/"
        port = 8081
      }
    }
  }
  containers {
    name  = "hello-3"
    image = "us-docker.pkg.dev/cloudrun/container/hello"
    env {
      name  = "PORT"
      value = "8082"
    }
    startup_probe {
      http_get {
        path = "/"
        port = 8082
      }
    }
  }
}
