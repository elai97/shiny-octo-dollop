variable "project_id" {
  type = string
}

variable "location" {
  type = string
}

variable "service_name" {
  type    = string
  default = "sandbox-service"
}

variable "container_image" {
  type        = string
  description = "The container image to deploy."
  default     = "us-docker.pkg.dev/cloudrun/container/hello"
}

variable "db_connection_name" {
  type        = string
  description = "The connection name of the Cloud SQL instance."
}

variable "vpc_connector_id" {
  type        = string
  description = "The ID of the Serverless VPC Access Connector."
}