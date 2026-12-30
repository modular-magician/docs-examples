resource "google_compute_region_security_policy" "default" {
  name        = "my-sec-policy-labels-${local.name_suffix}"
  description = "region security policy with labels"
  type        = "CLOUD_ARMOR"
  labels = {
    env  = "dev"
    team = "security"
  }
}
