resource "google_contact_center_insights_authorized_view_set" "full" {
  location               = "us-central1"
  authorized_view_set_id = "example-authorized-view-set-${local.name_suffix}"
  display_name           = "My Authorized View Set"
}
