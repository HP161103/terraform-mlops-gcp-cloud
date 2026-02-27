terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# Enable required APIs
resource "google_project_service" "compute" {
  service            = "compute.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "storage" {
  service            = "storage.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "artifact_registry" {
  service            = "artifactregistry.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "vertex_ai" {
  count              = var.enable_vertex_ai ? 1 : 0
  service            = "aiplatform.googleapis.com"
  disable_on_destroy = false
}

# Modules
module "storage" {
  source             = "./modules/storage"
  region             = var.region
  bucket_suffix      = var.bucket_suffix
  environment        = var.environment
  data_lifecycle_age = var.data_lifecycle_age
  depends_on         = [google_project_service.storage]
}

module "compute" {
  source       = "./modules/compute"
  environment  = var.environment
  machine_type = var.machine_type
  zone         = var.zone
  disk_size_gb = var.disk_size_gb
  depends_on   = [google_project_service.compute]
}

module "mlops" {
  source           = "./modules/mlops"
  region           = var.region
  environment      = var.environment
  docker_repo_id   = var.docker_repo_id
  enable_vertex_ai = var.enable_vertex_ai
  depends_on       = [google_project_service.artifact_registry, google_project_service.vertex_ai]
}
