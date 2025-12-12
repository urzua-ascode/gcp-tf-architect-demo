provider "google" {
  project = var.project_id
  region  = var.region
}

# --- Module: Governance (Org Policies / Folders) ---
# Commented out if permissions are missing, but part of the design
# module "governance" {
#   source    = "../../modules/governance"
#   parent_id = "organizations/YOUR_ORG_ID"
# }

# --- Module: Networking ---
module "network" {
  source       = "../../modules/network"
  project_id   = var.project_id
  region       = var.region
  network_name = "dev-vpc"
}

# --- Module: Compute (GKE & Cloud Run) ---
module "compute" {
  source       = "../../modules/compute"
  project_id   = var.project_id
  region       = var.region
  network_name = module.network.vpc_name
  subnet_name  = module.network.private_subnet_name
  
  depends_on   = [module.network]
}

# --- Module: Data (SQL, Storage, Firestore) ---
module "data" {
  source     = "../../modules/data"
  project_id = var.project_id
  region     = var.region
  vpc_id     = module.network.vpc_id

  depends_on = [module.network]
}

# --- Module: Event (Pub/Sub) ---
module "event" {
  source     = "../../modules/event"
  project_id = var.project_id
}
