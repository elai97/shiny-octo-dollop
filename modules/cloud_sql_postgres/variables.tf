variable "project_id" {
  type        = string
}

variable "region" {
  type        = string
}

variable "instance_name" {
  type        = string
  default     = "sandbox-pg-instance"
}

variable "database_name" {
  type        = string
  default     = "sandbox_db"
}

variable "db_user_name" {
  type        = string
  default     = "sandbox_user"
}

variable "network_id" {
  type        = string
  description = "The network ID for private IP."
}

variable "private_vpc_connection_id" {
  type        = string
  description = "The ID of the private VPC connection for Cloud SQL."
  default     = null
}