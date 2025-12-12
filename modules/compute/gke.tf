resource "google_container_cluster" "primary" {
  name     = "${var.cluster_name}"
  location = var.region
  project  = var.project_id

  enable_autopilot = true

  network    = var.network_name
  subnetwork = var.subnet_name

  ip_allocation_policy {
    cluster_secondary_range_name  = "gke-pods"
    services_secondary_range_name = "gke-services"
  }

  private_cluster_config {
    enable_private_nodes    = true
    enable_private_endpoint = false # Allow public access to master for demo simplicity
    master_ipv4_cidr_block  = "172.16.0.0/28"
  }

  # Allow access to master from authorized networks (e.g., your IP)
  master_authorized_networks_config {
    cidr_blocks {
      cidr_block   = "0.0.0.0/0"
      display_name = "Allow All (Demo)"
    }
  }

  release_channel {
    channel = "REGULAR"
  }
}
