# For generating a random password for the DB user
resource "random_password" "db_password" {
  length  = 16
  special = false
}

# Cloud SQL PostgreSQL Instance
resource "google_sql_database_instance" "postgres_instance" {
  project             = var.project_id
  name                = var.instance_name
  region              = var.region
  database_version    = "POSTGRES_14"

  settings {
    tier = "db-g1-small" # Good for a sandbox
    ip_configuration {
      ipv4_enabled    = false # Disable public IP
      private_network = var.network_id
    }
  }

  # Prevent accidental deletion in a real environment
  # For a sandbox, 'false' is okay to make cleanup easy
  deletion_protection = false

  # Ensure private VPC connection is established before creating the instance
  depends_on = [var.private_vpc_connection_id]
}

# A database within the instance
resource "google_sql_database" "database" {
  project  = var.project_id
  instance = google_sql_database_instance.postgres_instance.name
  name     = var.database_name
}

# A user for the database
resource "google_sql_user" "db_user" {
  project  = var.project_id
  instance = google_sql_database_instance.postgres_instance.name
  name     = var.db_user_name
  password = random_password.db_password.result
}