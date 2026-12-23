resource "google_artifact_registry_repository" "my-repo" {
  location      = "us-central1"
  repository_id = "apt-custom-remote-${local.name_suffix}"
  description   = "example remote custom apt repository"
  format        = "APT"
  mode          = "REMOTE_REPOSITORY"
  remote_repository_config {
    description = "custom apt remote repository"
    apt_repository {
      custom_repository {
        uri = "https://deb.debian.org/debian/dists/bookworm"
      }
    }
  }
}
