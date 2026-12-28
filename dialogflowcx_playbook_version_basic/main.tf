resource "google_dialogflow_cx_agent" "agent" {
  display_name          = "dialogflowcx-agent-basic-${local.name_suffix}"
  location              = "global"
  default_language_code = "en"
  time_zone             = "America/New_York"
  description           = "Example description."
}

resource "google_dialogflow_cx_playbook" "playbook" {
  parent       = google_dialogflow_cx_agent.agent.id
  display_name = "Example Playbook"
  goal         = "Example Goal"
}

resource "google_dialogflow_cx_playbook_version" "playbook_version" {
  parent = google_dialogflow_cx_playbook.playbook.id
}
