resource "google_compute_resource_policy" "policy" {
  name   = "gce-reservation-policy-${local.name_suffix}"
  region = "us-central1"

  group_placement_policy {
    collocation = "COLLOCATED"
  }
}

resource "google_compute_reservation" "gce_reservation" {
  name                          = "gce-reservation-resource-policies-${local.name_suffix}"
  zone                          = "us-central1-a"
  specific_reservation_required = true

  resource_policies = {
    policy1 = google_compute_resource_policy.policy.self_link
  }

  specific_reservation {
    count = 1
    instance_properties {
      machine_type = "c2-standard-4"
    }
  }
}
