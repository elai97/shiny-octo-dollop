output "instance_connection_name" {
  value       = google_sql_database_instance.postgres_instance.connection_name
  description = "The connection name of the SQL instance."
}

output "database_name" {
  value = google_sql_database.database.name
}

output "db_user_name" {
  value = google_sql_user.db_user.name
}

output "db_user_password" {
  value       = random_password.db_password.result
  sensitive   = true
  description = "The password for the database user."
}