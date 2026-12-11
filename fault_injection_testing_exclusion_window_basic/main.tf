resource "google_fault_injection_testing_exclusion_window" "default" {
  location            = "us-central1"
  exclusion_window_id = "exwin-${local.name_suffix}"
  duration            = "3600s"
}
