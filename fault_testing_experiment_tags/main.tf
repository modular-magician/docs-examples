data "google_project" "project" {}

data "google_tags_tag_key" "tag_key" {
  parent     = data.google_project.project.id
  short_name = "tag_key-${local.name_suffix}"
}

data "google_tags_tag_value" "tag_value" {
  parent     = data.google_tags_tag_key.tag_key.id
  short_name = "tag_value-${local.name_suffix}"
}

resource "google_compute_instance" "target" {
  name         = "fit-exp-tags-vm-${local.name_suffix}"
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

resource "google_fault_testing_experiment_template" "template" {
  location               = "us-central1"
  experiment_template_id = "exp-tags-tmpl-${local.name_suffix}"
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

resource "google_fault_testing_experiment" "default" {
  location            = "us-central1"
  experiment_id       = "exp-tags-${local.name_suffix}"
  experiment_template = google_fault_testing_experiment_template.template.name
  deletion_policy     = "FORCE"

  tags = {
    (data.google_tags_tag_key.tag_key.namespaced_name) = data.google_tags_tag_value.tag_value.short_name
  }
}
