resource "google_dataplex_data_domain" "primary" {
  location       = "us-central1"
  data_domain_id = "data-domain-basic-${local.name_suffix}"
  display_name   = "Basic Data Domain"

  contacts {
    identities {
      contact_name = "Alice Owner"
      contact_role = "owner"
    }
  }
}
