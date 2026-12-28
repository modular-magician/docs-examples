resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "deploy-enum-attr-${local.name_suffix}"
  display_name = "Deployment Enum Attribute"
  scope        = "DEPLOYMENT"
  data_type    = "ENUM"

  allowed_values {
    id           = "tier-1"
    display_name = "Tier 1"
  }

  allowed_values {
    id           = "tier-2"
    display_name = "Tier 2"
  }
}

resource "google_apihub_attribute" "string_attr" {
  location     = "us-central1"
  attribute_id = "deploy-string-attr-${local.name_suffix}"
  display_name = "Deployment String Attribute"
  scope        = "DEPLOYMENT"
  data_type    = "STRING"
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "deploy-json-attr-${local.name_suffix}"
  display_name = "Deployment JSON Attribute"
  scope        = "DEPLOYMENT"
  data_type    = "JSON"
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "deploy-uri-attr-${local.name_suffix}"
  display_name = "Deployment URI Attribute"
  scope        = "DEPLOYMENT"
  data_type    = "URI"
}

resource "google_apihub_deployment" "default" {
  location           = "us-central1"
  deployment_id      = "example-deployment-full-${local.name_suffix}"
  display_name       = "Example Full Deployment"
  description        = "Initial deployment description"
  resource_uri       = "organizations/example-org/environments/dev/apis/example-deployment-full-${local.name_suffix}"
  endpoints          = ["https://example.com/v1/orders"]
  source_project     = "example-source-project"
  source_environment = "dev"
  source_revision    = "1"

  documentation {
    external_uri = "https://example.com/docs/orders"
  }

  deployment_type {
    enum_values {
      values {
        id = "apigee"
      }
    }
  }

  slo {
    enum_values {
      values {
        id = "99-99"
      }
    }
  }

  environment {
    enum_values {
      values {
        id = "development"
      }
    }
  }

  management_url {
    uri_values {
      values = ["https://example.com/manage/orders"]
    }
  }

  source_uri {
    uri_values {
      values = ["https://example.com/source/orders"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.enum_attr.name
    enum_values {
      values {
        id = "tier-1"
      }
    }
  }

  attributes {
    attribute = google_apihub_attribute.string_attr.name
    string_values {
      values = ["initial-tag"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.json_attr.name
    json_values {
      values = [jsonencode({ owner = "team-a" })]
    }
  }

  attributes {
    attribute = google_apihub_attribute.uri_attr.name
    uri_values {
      values = ["https://example.com/runbook/v1"]
    }
  }
}
