variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  type    = string
  default = "us-central1"
}

variable "zone" {
  type    = string
  default = "us-central1-a"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "bucket_suffix" {
  type = string
}

variable "data_lifecycle_age" {
  type    = number
  default = 30
}

variable "machine_type" {
  type    = string
  default = "e2-medium"
}

variable "disk_size_gb" {
  type    = number
  default = 30
}

variable "enable_vertex_ai" {
  type    = bool
  default = true
}

variable "docker_repo_id" {
  type    = string
  default = "moment-docker-repo"
}
