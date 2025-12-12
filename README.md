# GCP Cloud Architect Portfolio Demo

This repository contains a comprehensive Google Cloud Platform infrastructure project using Terraform. It is designed to demonstrate advanced Cloud Architect capabilities, including:

*   **Govarnance**: Landing Zones, Folder Hierarchies, Organization Policies.
*   **Networking**: VPC Design, Subnets, Cloud NAT, Firewalls.
*   **Compute**: Microservices architecture using GKE Autopilot and Cloud Run.
*   **Data**: Cloud SQL (PostgreSQL), Firestore, and Cloud Storage.
*   **Event-Driven**: Pub/Sub integration.
*   **Security**: IAM, Private Connectivity.
*   **CI/CD**: GitHub Actions workflows (proposed).

## Architecture

The architecture follows a standard Microservices pattern:

1.  **Frontend/API Gateway**: Cloud Run (Serverless).
2.  **Core Services**: GKE Autopilot (Scalable, Managed).
3.  **Data Layer**: Cloud SQL & Firestore.
4.  **Asynchronous Processing**: Pub/Sub connecting services.

## Directory Structure

```
gcp-tf-architect-demo/
├── environments/        # Environment-specific configurations (Dev, Prod)
│   └── dev/
├── modules/             # Reusable Terraform modules
│   ├── governance/      # Org policies, Folders
│   ├── network/         # VPC, Firewall, NAT
│   ├── compute/         # GKE, Cloud Run
│   ├── data/            # DBs, Storage
│   └── security/        # IAM, KMS
├── README.md            # This file
└── AS-BUILT.md          # Detailed Architecture documentation
```

## Prerequisites

*   Terraform >= 1.0
*   GCP Project / Organization Access

## Usage

Navigate to an environment and apply:

```bash
cd environments/dev
terraform init
terraform apply
```
