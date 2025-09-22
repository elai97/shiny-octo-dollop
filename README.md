# Solid MFB Infrastructure

This repository contains Terraform modules for deploying a cloud infrastructure on Google Cloud Platform (GCP), including:

- **Networking**: VPC, subnets, and VPC connector
- **Cloud SQL PostgreSQL**: Managed database instance
- **Pub/Sub**: Message queue and subscription
- **Cloud Run**: Containerized application deployment

## Prerequisites

Before using this infrastructure, ensure you have:

1. **Google Cloud SDK** installed and configured
2. **Terraform** (version 1.0 or later) installed
3. **GCP Project** with billing enabled
4. **Required APIs** enabled (handled automatically by Terraform)
5. **Service Account** with appropriate permissions

### Required GCP APIs

The following APIs will be automatically enabled by Terraform:

- Cloud Run API
- Cloud SQL Admin API
- Pub/Sub API
- VPC Access API
- Compute Engine API
- Identity and Access Management API

### Service Account Permissions

Your service account or user account needs the following roles:

- Project Editor (or more granular permissions for each service)
- Storage Admin (for Terraform state bucket)

## Setup Instructions

### 1. Clone and Configure

```bash
git clone <repository-url>
cd solid-mfb-infra
```

### 2. Create Terraform State Bucket

First, create a GCS bucket for storing Terraform state:

```bash
# Replace with your project ID and bucket name
gsutil mb gs://your-terraform-state-bucket-name
```

### 3. Configure Backend

Update the backend configuration:

```bash
cd sandbox
cp backend.tf.example backend.tf
```

Edit `backend.tf` and replace `your-terraform-state-bucket-name` with your actual bucket name.

### 4. Configure Variables

Create your Terraform variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and update the following values:

```hcl
gcp_project_id = "your-actual-gcp-project-id"
gcp_region     = "us-central1"  # or your preferred region
```

### 5. Initialize and Apply

Initialize Terraform:

```bash
terraform init
```

Review the planned changes:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```
