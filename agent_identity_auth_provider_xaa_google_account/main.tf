resource "google_agent_identity_auth_provider" "default" {
  location         = "us-central1"
  auth_provider_id = "xaa-ga-provider-${local.name_suffix}"
  description      = "Cross-App Access auth provider with Google Account issuer"

  auth_provider_type_params {
    xaa_auth_provider {
      google_account {}
      id_token_input {
        agent_identity_pool {}
      }
    }
  }
}
