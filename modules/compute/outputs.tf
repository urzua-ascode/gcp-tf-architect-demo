output "cluster_endpoint" {
  value = google_container_cluster.primary.endpoint
}

output "cloud_run_url" {
  value = google_cloud_run_service.default.status[0].url
}
