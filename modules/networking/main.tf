# Enable required APIs for networking
resource "google_project_service" "servicenetworking" {
  project = var.project_id
  service = "servicenetworking.googleapis.com"
}

# Main VPC Network
resource "google_compute_network" "vpc" {
  project                 = var.project_id
  name                    = var.network_name
  auto_create_subnetworks = false
}

# Subnet for the Serverless VPC Connector
resource "google_compute_subnetwork" "connector_subnet" {
  project                  = var.project_id
  name                     = "${var.network_name}-connector-subnet"
  ip_cidr_range            = "10.8.0.0/28"
  region                   = var.region
  network                  = google_compute_network.vpc.id
}

# Required for private service connection to Cloud SQL
resource "google_compute_global_address" "private_ip_address" {
  project      = var.project_id
  name         = "${var.network_name}-private-ip-for-sql"
  purpose      = "VPC_PEERING"
  address_type = "INTERNAL"
  prefix_length = 16
  network      = google_compute_network.vpc.id
}

resource "google_service_networking_connection" "private_vpc_connection" {
  network                 = google_compute_network.vpc.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.private_ip_address.name]
  depends_on = [google_project_service.servicenetworking]
}

# Serverless VPC Access Connector
resource "google_vpc_access_connector" "connector" {
  project        = var.project_id
  name           = var.connector_name
  region         = var.region
  subnet {
    name = google_compute_subnetwork.connector_subnet.name
  }
  machine_type = "e2-micro"
  depends_on = [google_project_service.servicenetworking]
}