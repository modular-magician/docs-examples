data "google_project" "project" {}

resource "google_compute_instance" "target" {
  name         = "fit-val-vm-${local.name_suffix}"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
  }
}

resource "google_fault_injection_testing_validation" "default" {
  location      = "us-central1"
  validation_id = "validation-${local.name_suffix}"

  action {
    gce_fail_compute {
      instances {
        instances = [
          "projects/${data.google_project.project.project_id}/zones/${google_compute_instance.target.zone}/instances/${google_compute_instance.target.name}",
        ]
      }
    }
  }
}
