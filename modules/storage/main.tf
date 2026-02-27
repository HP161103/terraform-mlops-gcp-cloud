resource "google_storage_bucket" "raw" {
  name          = "mlops-raw-data-${var.bucket_suffix}"
  location      = var.region
  force_destroy = true

  labels = {
    stage       = "raw"
    environment = var.environment
    managed_by  = "terraform"
  }

  versioning {
    enabled = true
  }

  lifecycle_rule {
    action {
      type          = "SetStorageClass"
      storage_class = "NEARLINE"
    }
    condition {
      age = var.data_lifecycle_age
    }
  }
}

resource "google_storage_bucket" "processed" {
  name          = "mlops-processed-data-${var.bucket_suffix}"
  location      = var.region
  force_destroy = true

  labels = {
    stage       = "processed"
    environment = var.environment
    managed_by  = "terraform"
  }

  versioning {
    enabled = true
  }
}

resource "google_storage_bucket" "artifacts" {
  name          = "mlops-model-artifacts-${var.bucket_suffix}"
  location      = var.region
  force_destroy = true

  labels = {
    stage       = "artifacts"
    environment = var.environment
    managed_by  = "terraform"
  }

  versioning {
    enabled = true
  }
}
