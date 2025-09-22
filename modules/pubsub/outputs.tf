output "topic_id" {
  value       = google_pubsub_topic.topic.id
  description = "The ID of the Pub/Sub topic."
}

output "subscription_id" {
  value       = google_pubsub_subscription.subscription.id
  description = "The ID of the Pub/Sub subscription."
}