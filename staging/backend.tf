
terraform {
  backend "gcs" {
    bucket = "playground-tfstate-bucket-t7"
    prefix = "staging"
  }
}
