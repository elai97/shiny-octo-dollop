variable "project_id" {
  type        = string
  description = "The GCP project ID."
}

variable "region" {
  type        = string
  description = "The GCP region for resources."
}

variable "network_name" {
  type        = string
  default     = "sandbox-vpc"
  description = "The name of the VPC network."
}

variable "connector_name" {
  type        = string
  default     = "sandbox-vpc-connector"
  description = "Name for the Serverless VPC Access Connector."
}