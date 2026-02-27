variable "region" {
  type = string
}

variable "bucket_suffix" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "data_lifecycle_age" {
  type    = number
  default = 30
}
