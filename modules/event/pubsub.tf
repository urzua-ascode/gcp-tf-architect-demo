resource "google_pubsub_topic" "topic" {
  name    = "${var.topic_name}"
  project = var.project_id
}

resource "google_pubsub_subscription" "subscription" {
  name    = "${var.topic_name}-sub"
  topic   = google_pubsub_topic.topic.name
  project = var.project_id

  ack_deadline_seconds = 20

  # Example dead letter policy
  dead_letter_policy {
    dead_letter_topic     = google_pubsub_topic.dead_letter.id
    max_delivery_attempts = 5
  }
}

resource "google_pubsub_topic" "dead_letter" {
  name    = "${var.topic_name}-dead-letter"
  project = var.project_id
}
