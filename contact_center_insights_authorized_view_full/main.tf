resource "google_contact_center_insights_authorized_view_set" "set" {
  location               = "us-central1"
  authorized_view_set_id = "example-authorized-view-set-${local.name_suffix}"
  display_name           = "Example Authorized View Set"
}

resource "google_contact_center_insights_authorized_view" "default" {
  location            = "us-central1"
  authorized_view_set = google_contact_center_insights_authorized_view_set.set.authorized_view_set_id
  authorized_view_id  = "example-authorized-view-${local.name_suffix}"
  display_name        = "Full Authorized View"
  conversation_filter = "agent_id=\"123\""
}
