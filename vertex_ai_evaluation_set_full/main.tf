resource "google_vertex_ai_evaluation_item" "evaluation_item" {
  region               = "us-east1"
  display_name         = "eval-item-${local.name_suffix}"
  evaluation_item_type = "REQUEST"
  evaluation_request {
    prompt {
      text = "hello"
    }
  }
}

resource "google_vertex_ai_evaluation_set" "evaluation_set" {
  region       = "us-east1"
  display_name = "eval-set-${local.name_suffix}"
  evaluation_items = [
    google_vertex_ai_evaluation_item.evaluation_item.id,
  ]
  metadata = jsonencode({
    "env" = "test"
  })
  labels = {
    env = "test"
  }
  encryption_spec {
    kms_key_name = "projects/my-project/locations/us-east1/keyRings/my-kr/cryptoKeys/my-key-${local.name_suffix}"
  }
  agent_configs {
    name        = "router_agent"
    agent_id    = "router_agent"
    agent_type  = "RouterAgent"
    description = "Routes user requests to specialized sub-agents."
    instruction = "Route the request to the appropriate sub-agent."
    sub_agents  = ["worker_agent"]
    tools = jsonencode([
      {
        functionDeclarations = [
          {
            name        = "get_weather"
            description = "Get the current weather for a given location."
            parameters = {
              type = "OBJECT"
              properties = {
                location = {
                  type = "STRING"
                }
              }
              required = ["location"]
            }
          }
        ]
      }
    ])
  }
}
