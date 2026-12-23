resource "google_identity_platform_default_supported_idp_config" "idp_config" {
  enabled       = true
  idp_id        = "apple.com"
  client_id     = "apple-client-${local.name_suffix}"
  client_secret = "secret"

  apple_sign_in_config {
    bundle_ids = ["com.example.app-b", "com.example.app-a"]

    code_flow_config {
      key_id      = "KEY1234567"
      private_key = trimspace(file("../../test-fixtures/private-key.pem"))
      team_id     = "TEAM123456"
    }
  }
}
