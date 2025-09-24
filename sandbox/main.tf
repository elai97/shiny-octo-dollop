terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
    random = {
      source = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

# Enable all necessary APIs
resource "google_project_service" "apis" {
  project                    = var.gcp_project_id
  for_each = toset([
    "run.googleapis.com",
    "sqladmin.googleapis.com",
    "pubsub.googleapis.com",
    "vpcaccess.googleapis.com",
    "compute.googleapis.com",
    "iam.googleapis.com"
  ])
  service                    = each.key
  disable_on_destroy         = false
}

# Create the core networking infrastructure
module "networking" {
  source         = "../modules/networking"
  project_id     = var.gcp_project_id
  region         = var.gcp_region
  network_name   = "sandbox-vpc"
  connector_name = "sandbox-vpc-connector"
  depends_on     = [google_project_service.apis]
}

# Provision the PostgreSQL Database
module "cloud_sql_postgres" {
  source                    = "../modules/cloud_sql_postgres"
  project_id                = var.gcp_project_id
  region                    = var.gcp_region
  instance_name             = "sandbox-pg-instance"
  database_name             = "sandbox_db"
  db_user_name              = "sandbox_user"
  network_id                = module.networking.network_id
  private_vpc_connection_id = module.networking.private_vpc_connection_id
  depends_on                = [google_project_service.apis, module.networking]
}

# Provision the Pub/Sub topic and subscription
module "pubsub" {
  source             = "../modules/pubsub"
  project_id         = var.gcp_project_id
  topic_name         = "sandbox-topic"
  subscription_name  = "sandbox-subscription"
  depends_on         = [google_project_service.apis]
}

# Provision the Cloud Run service
module "cloud_run" {
  source             = "../modules/cloud_run"
  project_id         = var.gcp_project_id
  location           = var.gcp_region
  service_name       = "sandbox-service"
  db_connection_name = module.cloud_sql_postgres.instance_connection_name
  vpc_connector_id   = module.networking.connector_id
  depends_on         = [google_project_service.apis, module.cloud_sql_postgres]
}