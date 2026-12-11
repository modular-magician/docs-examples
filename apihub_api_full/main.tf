resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "api-enum-attr-${local.name_suffix}"
  display_name = "API Enum Attribute"
  scope        = "API"
  data_type    = "ENUM"

  allowed_values {
    id           = "val-1"
    display_name = "Value 1"
  }

  allowed_values {
    id           = "val-2"
    display_name = "Value 2"
  }
}

resource "google_apihub_attribute" "string_attr" {
  location     = "us-central1"
  attribute_id = "api-string-attr-${local.name_suffix}"
  display_name = "API String Attribute"
  scope        = "API"
  data_type    = "STRING"

  depends_on = [google_apihub_attribute.enum_attr]
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "api-json-attr-${local.name_suffix}"
  display_name = "API JSON Attribute"
  scope        = "API"
  data_type    = "JSON"

  depends_on = [google_apihub_attribute.string_attr]
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "api-uri-attr-${local.name_suffix}"
  display_name = "API URI Attribute"
  scope        = "API"
  data_type    = "URI"

  depends_on = [google_apihub_attribute.json_attr]
}

resource "google_apihub_api" "default" {
  location     = "us-central1"
  api_id       = "example-api-full-${local.name_suffix}"
  display_name = "Example API"
  description  = "Initial API description"
  fingerprint  = "fp-1-example-api-full-${local.name_suffix}"

  documentation {
    external_uri = "https://example.com/docs/v1"
  }

  owner {
    display_name = "API Team"
    email        = "api-team@example.com"
  }

  target_user {
    enum_values {
      values {
        id = "internal"
      }
    }
  }

  team {
    enum_values {
      values {
        id = "example-team"
      }
    }
  }

  business_unit {
    enum_values {
      values {
        id = "example-business-unit"
      }
    }
  }

  maturity_level {
    enum_values {
      values {
        id = "level-1"
      }
    }
  }

  api_style {
    enum_values {
      values {
        id = "rest"
      }
    }
  }

  service_type {
    enum_values {
      values {
        id = "code"
      }
    }
  }

  api_requirements {
    uri_values {
      values = ["https://example.com/requirements/v1"]
    }
  }

  api_functional_requirements {
    uri_values {
      values = ["https://example.com/functional/v1"]
    }
  }

  api_technical_requirements {
    uri_values {
      values = ["https://example.com/technical/v1"]
    }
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
      values = ["string-val-1"]
    }
  }

  attributes {
    attribute = google_apihub_attribute.json_attr.name
    json_values {
      values = [jsonencode({ tier = "gold" })]
    }
  }

  attributes {
    attribute = google_apihub_attribute.uri_attr.name
    uri_values {
      values = ["https://example.com/attr/v1"]
    }
  }
}
