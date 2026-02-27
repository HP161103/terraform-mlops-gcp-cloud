resource "google_artifact_registry_repository" "docker_repo" {
  location      = var.region
  repository_id = var.docker_repo_id
  description   = "Docker images for MLOps pipeline"
  format        = "DOCKER"

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "google_vertex_ai_dataset" "primary" {
  count        = var.enable_vertex_ai ? 1 : 0
  display_name = "moment-dataset-${var.environment}"
  region       = var.region

  metadata_schema_uri = "gs://google-cloud-aiplatform/schema/dataset/metadata/tabular_1.0.0.yaml"

  labels = {
    environment = var.environment
    project     = "moment"
  }
}

resource "google_vertex_ai_endpoint" "serving" {
  count        = var.enable_vertex_ai ? 1 : 0
  name         = "moment-endpoint-${var.environment}"
  display_name = "moment-endpoint-${var.environment}"
  location     = var.region

  labels = {
    environment = var.environment
    project     = "moment"
  }
}
