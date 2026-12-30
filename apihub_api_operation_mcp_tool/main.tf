resource "google_apihub_api_operation" "default" {
  location         = "us-central1"
  api              = "my-mcp-api"
  version          = "my-mcp-version"
  api_operation_id = "mcp-tool-op-${local.name_suffix}"

  details {
    mcp_tool {
      name        = "get-weather-${local.name_suffix}"
      title       = "Get Weather"
      description = "Fetches weather forecast"

      annotations {
        title            = "Weather Tool Annotation"
        read_only_hint   = true
        destructive_hint = true
        idempotent_hint  = true
        open_world_hint  = true
        additional_hints = {
          category = "weather"
          tier     = "standard"
        }
      }

      input_schema {
        json_schema = jsonencode({
          type = "object"
          properties = {
            city = {
              type = "string"
            }
          }
        })
      }

      output_schema {
        json_schema = jsonencode({
          type = "object"
          properties = {
            temp = {
              type = "number"
            }
          }
        })
      }
    }
  }
}
