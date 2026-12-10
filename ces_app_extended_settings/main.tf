resource "google_ces_app" "ces_app_extended_settings" {
  app_id       = "app-extended-id-${local.name_suffix}"
  location     = "us"
  display_name = "my-app-extended-${local.name_suffix}"

  logging_settings {
    conversation_logging_settings {
      disable_conversation_logging = true
    }

    evaluation_audio_recording_config {
      gcs_bucket      = "gs://fake-eval-audio-recordings"
      gcs_path_prefix = "eval/prefix-1/$session"
    }

    unredacted_audio_recording_config {
      gcs_bucket      = "gs://fake-unredacted-audio-recordings"
      gcs_path_prefix = "unredacted/prefix-1/$session"
    }
  }

  variable_declarations {
    name        = "items_list"
    description = "Array variable with item count constraints"
    schema {
      type      = "ARRAY"
      min_items = 1
      max_items = 10
    }
  }

  variable_declarations {
    name        = "score"
    description = "Number variable with value bounds"
    schema {
      type    = "NUMBER"
      minimum = 1.5
      maximum = 10.5
    }
  }

  default_channel_profile {
    channel_type            = "WEB_UI"
    profile_id              = "profile-id"
    noise_suppression_level = "low"
    instagram_config {
      instagram_account_id = "123456789012345"
    }
  }

  time_zone_settings {
    time_zone = "America/Los_Angeles"
  }
}
