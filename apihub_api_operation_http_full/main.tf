resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "op-enum-attr-${local.name_suffix}"
  display_name = "Operation Enum Attribute"
  scope        = "API_OPERATION"
  data_type    = "ENUM"

  allowed_values {
    id           = "val-1"
    display_name = "Value 1"
    description  = "First enum value"
  }

  allowed_values {
    id           = "val-2"
    display_name = "Value 2"
    description  = "Second enum value"
  }
}

resource "google_apihub_attribute" "string_attr" {
  location     = "us-central1"
  attribute_id = "op-string-attr-${local.name_suffix}"
  display_name = "Operation String Attribute"
  scope        = "API_OPERATION"
  data_type    = "STRING"
  cardinality  = 2
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "op-json-attr-${local.name_suffix}"
  display_name = "Operation JSON Attribute"
  scope        = "API_OPERATION"
  data_type    = "JSON"
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "op-uri-attr-${local.name_suffix}"
  display_name = "Operation URI Attribute"
  scope        = "API_OPERATION"
  data_type    = "URI"
}

resource "google_apihub_api_operation" "default" {
  location         = "us-central1"
  api              = "my-api"
  version          = "my-version"
  api_operation_id = "http-full-op-${local.name_suffix}"

  deployments = [
    "projects/my-project/locations/us-central1/deployments/my-deployment-1",
    "projects/my-project/locations/us-central1/deployments/my-deployment-2",
  ]

  attributes {
    attribute = google_apihub_attribute.enum_attr.name
    enum_values {
      values {
        id = "val-1"
      }
    }
  }

  attributes {
    attribute = google_apihub_attribute.string_attr.name
    string_values {
      values = ["initial-string"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.json_attr.name
    json_values {
      values = [jsonencode({ env = "dev" })]
    }
  }

  attributes {
    attribute = google_apihub_attribute.uri_attr.name
    uri_values {
      values = ["https://example.com/initial"]
    }
  }

  details {
    description = "Initial HTTP operation description"
    deprecated  = true

    documentation {
      external_uri = "https://example.com/docs/v1"
    }

    http_operation {
      path {
        path        = "/v1/items-${local.name_suffix}"
        description = "Initial path description"
      }
      method = "GET"
    }
  }
}
