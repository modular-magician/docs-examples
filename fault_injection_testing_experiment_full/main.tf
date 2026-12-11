data "google_project" "project" {}

resource "google_compute_instance" "target" {
  name         = "fit-exp-vm-${local.name_suffix}"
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

resource "google_fault_injection_testing_experiment_template" "template" {
  location               = "us-central1"
  experiment_template_id = "exp-template-${local.name_suffix}"
  display_name           = "GCE Instance Failover Template"
  duration               = "3600s"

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

resource "google_fault_injection_testing_experiment" "default" {
  location                = "us-central1"
  experiment_id           = "experiment-${local.name_suffix}"
  display_name            = "GCE Instance Failover Experiment"
  description             = "Test application resilience to VM failure"
  experiment_template     = google_fault_injection_testing_experiment_template.template.name
  start_on_create_enabled = false
}
