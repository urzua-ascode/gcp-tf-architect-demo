resource "google_sql_database_instance" "instance" {
  name             = "${var.db_name}-${random_id.db_suffix.hex}"
  database_version = "POSTGRES_14"
  region           = var.region
  project          = var.project_id

  settings {
    tier = "db-f1-micro" # Use smallest for demo; allow user to scale
    
    ip_configuration {
      ipv4_enabled    = false
      private_network = var.vpc_id
    }
  }

  deletion_protection = false # For demo ease of cleanup
}

resource "random_id" "db_suffix" {
  byte_length = 4
}


resource "google_sql_database" "database" {
  name     = "app-db"
  instance = google_sql_database_instance.instance.name
  project  = var.project_id
}

resource "google_sql_user" "users" {
  name     = "appuser"
  instance = google_sql_database_instance.instance.name
  password = "changeme" # Use Secret Manager in production
  project  = var.project_id
}
