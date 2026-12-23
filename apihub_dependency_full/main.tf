resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "dep-enum-attr-${local.name_suffix}"
  display_name = "Dependency Enum Attribute"
  scope        = "DEPENDENCY"
  data_type    = "ENUM"
  cardinality  = 2

  allowed_values {
    id           = "val-1"
    display_name = "Value 1"
    description  = "First value"
  }

  allowed_values {
    id           = "val-2"
    display_name = "Value 2"
    description  = "Second value"
  }
}

resource "google_apihub_attribute" "string_attr" {
  location     = "us-central1"
  attribute_id = "dep-string-attr-${local.name_suffix}"
  display_name = "Dependency String Attribute"
  scope        = "DEPENDENCY"
  data_type    = "STRING"
  cardinality  = 2
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "dep-json-attr-${local.name_suffix}"
  display_name = "Dependency JSON Attribute"
  scope        = "DEPENDENCY"
  data_type    = "JSON"
  cardinality  = 2
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "dep-uri-attr-${local.name_suffix}"
  display_name = "Dependency URI Attribute"
  scope        = "DEPENDENCY"
  data_type    = "URI"
  cardinality  = 2
}

resource "google_apihub_dependency" "default" {
  location      = "us-central1"
  dependency_id = "example-dependency-full-${local.name_suffix}"
  description   = "Initial dependency description"

  consumer {
    operation_resource_name = "projects/my-project/locations/us-central1/apis/my-api/versions/my-version/operations/my-operation"
  }

  supplier {
    external_api_resource_name = "projects/my-project/locations/us-central1/externalApis/my-external-api"
  }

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
      values = ["{\"env\":\"staging\"}"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.uri_attr.name
    uri_values {
      values = ["https://example.com/v1"]
    }
  }
}
