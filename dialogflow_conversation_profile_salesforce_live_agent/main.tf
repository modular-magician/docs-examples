resource "google_dialogflow_conversation_profile" "salesforce_profile" {
  display_name  = "dialogflow-profile-salesforce-${local.name_suffix}"
  location      = "global"
  language_code = "en-US"
  human_agent_handoff_config {
    salesforce_live_agent_config {
      organization_id = "00Df1234561XY2Z"
      deployment_id   = "572f4123456XXXX"
      button_id       = "573f4123456XXXX"
      endpoint_domain = "d.la4-c2-phx.salesforceliveagent.com"
    }
  }
}
