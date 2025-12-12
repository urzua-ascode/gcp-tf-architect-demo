resource "google_cloud_run_service" "default" {
  name     = "${var.service_name}"
  location = var.region
  project  = var.project_id

  template {
    spec {
      containers {
        image = "gcr.io/google-samples/hello-app:1.0"
        ports {
          container_port = 8080
        }
      }
    }
  }

  traffic {
    percent         = 100
    latest_revision = true
  }
}

# Allow public access to the Cloud Run service
resource "google_cloud_run_service_iam_member" "public_access" {
  location = google_cloud_run_service.default.location
  project  = google_cloud_run_service.default.project
  service  = google_cloud_run_service.default.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}
