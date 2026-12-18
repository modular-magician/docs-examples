resource "google_apihub_attribute" "string_attr" {
  location     = "us-central1"
  attribute_id = "ext-api-str-attr-${local.name_suffix}"
  display_name = "External API String Attribute"
  scope        = "EXTERNAL_API"
  data_type    = "STRING"
  cardinality  = 2
}

resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "ext-api-enum-attr-${local.name_suffix}"
  display_name = "External API Enum Attribute"
  scope        = "EXTERNAL_API"
  data_type    = "ENUM"
  cardinality  = 2

  allowed_values {
    id           = "value-1"
    display_name = "Value 1"
    description  = "First allowed value"
  }

  allowed_values {
    id           = "value-2"
    display_name = "Value 2"
    description  = "Second allowed value"
  }
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "ext-api-json-attr-${local.name_suffix}"
  display_name = "External API JSON Attribute"
  scope        = "EXTERNAL_API"
  data_type    = "JSON"
  cardinality  = 2
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "ext-api-uri-attr-${local.name_suffix}"
  display_name = "External API URI Attribute"
  scope        = "EXTERNAL_API"
  data_type    = "URI"
  cardinality  = 2
}

resource "google_apihub_external_api" "default" {
  location        = "us-central1"
  external_api_id = "example-external-api-full-${local.name_suffix}"
  display_name    = "Example External API"
  description     = "An external third-party API tracked in API Hub."
  endpoints       = ["https://api.example.com/v1"]
  paths           = ["/users", "/orders"]

  documentation {
    external_uri = "https://docs.example.com/v1"
  }

  attributes {
    attribute = google_apihub_attribute.string_attr.name
    string_values {
      values = ["tier-1"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.enum_attr.name
    enum_values {
      values {
        id = "value-1"
      }
    }
  }

  attributes {
    attribute = google_apihub_attribute.json_attr.name
    json_values {
      values = [jsonencode({ env = "prod" })]
    }
  }

  attributes {
    attribute = google_apihub_attribute.uri_attr.name
    uri_values {
      values = ["https://status.example.com"]
    }
  }
}
