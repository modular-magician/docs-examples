resource "google_integrations_auth_config" "auth_config" {
  location     = "us-east4"
  display_name = "sfdc-channel-authconfig-${local.name_suffix}"
  decrypted_credential {
    credential_type = "USERNAME_AND_PASSWORD"
    username_and_password {
      username = "test-username"
      password = "test-password"
    }
  }
}

resource "google_integrations_sfdc_instance" "instance" {
  location          = "us-east4"
  display_name      = "sfdc-channel-instance-${local.name_suffix}"
  service_authority = "sfdc-channel-org-${local.name_suffix}.my.salesforce.com"
  auth_config_id    = [basename(google_integrations_auth_config.auth_config.name)]
}

resource "google_integrations_sfdc_channel" "example" {
  location      = "us-east4"
  sfdc_instance = basename(google_integrations_sfdc_instance.instance.name)
  display_name  = "test-sfdc-channel-${local.name_suffix}"
  channel_topic = "/data/ChangeEvents"
  description   = "SFDC channel description"
}
