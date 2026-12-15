resource "google_gemini_data_analytics_data_agent" "agent" {
  location      = "global"
  data_agent_id = "data-agent-cmek-${local.name_suffix}"
  display_name  = "Example data agent"

  data_analytics_agent {
    published_context {
      system_instruction = "Answer questions about the sample Shakespeare corpus."

      datasource_references {
        bq {
          table_references {
            project_id = "bigquery-public-data"
            dataset_id = "samples"
            table_id   = "shakespeare"
          }
        }
      }
    }
  }
}

resource "google_gemini_data_analytics_conversation" "example" {
  location        = "us-east4"
  conversation_id = "conversation-cmek-${local.name_suffix}"
  agents          = [google_gemini_data_analytics_data_agent.agent.name]
  kms_key         = "kms-key-${local.name_suffix}"
}
