variable "environment" {
  type = string
}

variable "machine_type" {
  type    = string
  default = "e2-medium"
}

variable "zone" {
  type = string
}

variable "disk_size_gb" {
  type    = number
  default = 30
}
