output "cloud_run_service_url" {
  value       = module.cloud_run.service_url
  description = "Public URL for the Cloud Run service."
}

output "database_password" {
  value       = module.cloud_sql_postgres.db_user_password
  description = "Password for the 'staging_user' database user."
  sensitive   = true
}

output "pubsub_topic_id" {
  value = module.pubsub.topic_id
}