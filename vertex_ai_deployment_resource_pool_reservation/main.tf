resource "google_compute_reservation" "reservation" {
  name                          = "vertex-drp-reservation-${local.name_suffix}"
  zone                          = "us-central1-a"
  specific_reservation_required = true

  specific_reservation {
    count = 1
    instance_properties {
      machine_type = "n1-standard-4"
    }
  }
}

resource "google_vertex_ai_deployment_resource_pool" "deployment_resource_pool" {
  region = "us-central1"
  name   = "example-drp-res-${local.name_suffix}"

  dedicated_resources {
    machine_spec {
      machine_type = "n1-standard-4"

      reservation_affinity {
        reservation_affinity_type = "SPECIFIC_RESERVATION"
        key                       = "compute.googleapis.com/reservation-name"
        values                    = [google_compute_reservation.reservation.id]
      }
    }

    min_replica_count = 1
    max_replica_count = 1
    spot              = false
  }

  disable_container_logging = false
}
