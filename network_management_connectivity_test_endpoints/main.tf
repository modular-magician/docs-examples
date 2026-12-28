resource "google_network_management_connectivity_test" "endpoints-test" {
  name = "conn-test-endpoints-${local.name_suffix}"
  source {
    gke_master_cluster            = "projects/test-project/locations/us-central1/clusters/name"
    cloud_sql_instance            = "projects/test-project/instances/name"
    cloud_run_job                 = "projects/test-project/locations/us-central1/jobs/name"
    datastream_private_connection = "projects/test-project/locations/us-central1/privateConnections/name"
    dms_private_connection        = "projects/test-project/locations/us-central1/privateConnections/name"
    gke_pod                       = "projects/test-project/locations/us-central1/clusters/cluster-name/namespaces/default/pods/pod-name"
    app_engine_version {
         uri = "apps/test-project/services/default/versions/name"
    }
    cloud_function {
      uri = "projects/test-project/locations/us-central1/functions/name"
    }
    cloud_run_revision {
        uri = "projects/test-project/locations/us-central1/revisions/name"
    }
    port = 80
  }
  destination {
    port = 443
    forwarding_rule = "projects/test-project/regions/us-central1/forwardingRules/name"
    gke_master_cluster = "projects/test-project/locations/us-central1/clusters/name"
    fqdn = "name.us-central1.gke.goog"
    cloud_sql_instance = "projects/test-project/instances/name"
    redis_instance = "projects/test-project/locations/us-central1/instances/name"
    redis_cluster = "projects/test-project/locations/us-central1/clusters/name"
    app_engine_version {
      uri = "apps/test-project/services/default/versions/name"
    }
    cloud_function {
      uri = "projects/test-project/locations/us-central1/functions/name"
    }
    cloud_run_revision {
      uri = "projects/test-project/locations/us-central1/revisions/name"
    }
    cloud_run_job = "projects/test-project/locations/us-central1/jobs/name"
    datastream_private_connection = "projects/test-project/locations/us-central1/privateConnections/name"
    dms_private_connection = "projects/test-project/locations/us-central1/privateConnections/name"
  }
  bypass_firewall_checks = true
  round_trip = true
}
