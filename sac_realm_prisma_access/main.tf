resource "google_network_security_sac_realm" "default" {
  name             = "sac-realm-name-${local.name_suffix}"
  labels = {
    label-one = "value-one"
  }
  security_service = "PALO_ALTO_PRISMA_ACCESS"
}
