resource "google_apihub_api" "example" {
  location     = "us-central1"
  api_id       = "example-api-full-${local.name_suffix}"
  display_name = "Example API"
}

resource "google_apihub_attribute" "enum_attr" {
  location     = "us-central1"
  attribute_id = "ver-enum-attr-${local.name_suffix}"
  display_name = "Version Enum Attribute"
  scope        = "VERSION"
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
  attribute_id = "ver-string-attr-${local.name_suffix}"
  display_name = "Version String Attribute"
  scope        = "VERSION"
  data_type    = "STRING"

  depends_on = [google_apihub_attribute.enum_attr]
}

resource "google_apihub_attribute" "json_attr" {
  location     = "us-central1"
  attribute_id = "ver-json-attr-${local.name_suffix}"
  display_name = "Version JSON Attribute"
  scope        = "VERSION"
  data_type    = "JSON"

  depends_on = [google_apihub_attribute.string_attr]
}

resource "google_apihub_attribute" "uri_attr" {
  location     = "us-central1"
  attribute_id = "ver-uri-attr-${local.name_suffix}"
  display_name = "Version URI Attribute"
  scope        = "VERSION"
  data_type    = "URI"

  depends_on = [google_apihub_attribute.json_attr]
}

resource "google_apihub_deployment" "deployment_1" {
  location      = "us-central1"
  deployment_id = "example-deployment-1-${local.name_suffix}"
  display_name  = "Example Deployment 1"
  resource_uri  = "organizations/example-org/environments/dev/apis/example-deployment-1-${local.name_suffix}"
  endpoints     = ["https://example.com/api-1"]

  deployment_type {
    enum_values {
      values {
        id = "apigee"
      }
    }
  }
}

resource "google_apihub_version" "default" {
  location            = "us-central1"
  api                 = google_apihub_api.example.api_id
  version_id          = "example-version-full-${local.name_suffix}"
  display_name        = "v1.0.0"
  description         = "Initial version description"
  deletion_policy     = "DELETE"
  deployments         = [google_apihub_deployment.deployment_1.name]
  selected_deployment = google_apihub_deployment.deployment_1.name

  documentation {
    external_uri = "https://example.com/docs/v1"
  }

  version_lifecycle {
    enum_values {
      values {
        id = "concept"
      }
    }
  }

  compliance {
    enum_values {
      values {
        id = "example-compliance"
      }
    }
  }

  accreditation {
    enum_values {
      values {
        id = "example-accreditation"
      }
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
}
