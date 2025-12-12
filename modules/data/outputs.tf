output "db_instance_connection_name" {
  value = google_sql_database_instance.instance.connection_name
}

output "bucket_name" {
  value = google_storage_bucket.assets.name
}
