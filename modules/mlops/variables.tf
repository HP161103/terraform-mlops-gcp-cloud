variable "region" {
  type = string
}

variable "environment" {
  type = string
}

variable "docker_repo_id" {
  type    = string
  default = "mlops-docker-repo"
}

variable "enable_vertex_ai" {
  type    = bool
  default = true
}
