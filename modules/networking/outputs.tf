output "network_id" {
  value       = google_compute_network.vpc.id
  description = "The self-link of the created VPC network."
}

output "connector_id" {
  value       = google_vpc_access_connector.connector.id
  description = "The ID of the Serverless VPC Access Connector."
}

output "private_vpc_connection_id" {
  value       = google_service_networking_connection.private_vpc_connection.id
  description = "The ID of the private VPC connection for Cloud SQL."
}