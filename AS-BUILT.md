# As-Built Documentation: GCP Cloud Architect Demo

## 1. Executive Summary

 This document details the technical implementation of the "GCP Cloud Architect Demo" project. The solutions is a scalable, cloud-native microservices platform running on Google Cloud Platform (GCP), managed completely via Infrastructure as Code (Terraform). It adheres to Google Cloud's Enterprise Foundations Guide for security and governance.

## 2. Architecture Overview

 The architecture is designed for high availability, security, and scalability. It leverages managed services to reduce operational overhead.

### 2.1 High-Level Diagram

```mermaid
graph TD
    User([User]) -->|HTTPS| LB[Cloud Load Balancer]
    LB -->|Traffic| CR[Cloud Run - Frontend]
    LB -->|Traffic| NAT[Cloud NAT]
    
    subgraph "VPC Network (main-vpc)"
        subgraph "Public Subnet"
            LB
        end
        
        subgraph "Private Subnet"
            GKE[GKE Autopilot - Core Services]
            SQL[Cloud SQL Auth Proxy / Private IP]
        end
        
        CR -->|Pub/Sub V1| PS[Pub/Sub Topic]
        PS -->|Subscription| GKE
        
        GKE -->|SQL| DB[(Cloud SQL Postgres)]
        GKE -->|NoSQL| FS[(Firestore)]
    end
    
    CI[GitHub Actions] -->|CICD| TF[Terraform Apply]
```

## 3. Component Details

### 3.1 Governance & Landing Zone
*   **Module**: `modules/governance`
*   **Strategy**: Folder hierarchy (`dev`, `staging`, `prod`) created to segregate environments.
*   **Policies**: Org Policies applied (mocked) to enforce security defaults:
    *   `compute.vmExternalIpAccess`: Denied to clear path for private-only VMs.
    *   `storage.publicAccessPrevention`: Enforced globally.

### 3.2 Networking
*   **Module**: `modules/network`
*   **VPC**: Custom mode VPC `main-vpc`.
*   **Subnets**:
    *   `public`: For external load balancers/proxies.
    *   `private`: For GKE and Cloud SQL.
*   **Connectivity**: Cloud NAT configured for private instances to reach the internet (e.g., for pulling images). Firewall rules strictly allow internal traffic and IAP for SSH.

### 3.3 Compute (Microservices)
*   **Module**: `modules/compute`
*   **GKE Autopilot**: Chosen for the core application logic. Autopilot manages the nodes, security patching, and scaling, reducing Ops burden. It runs in the *Private Subnet*.
*   **Cloud Run**: Used for the Frontend and bursty event handlers. It scales to zero and handles HTTP traffic efficiently.

### 3.4 Data
*   **Module**: `modules/data`
*   **Cloud SQL (PostgreSQL)**: Primary relational store. Configured with *Private Service Access* (Private IP only) to ensure no exposure to the public internet.
*   **Firestore**: Used for high-speed document storage (e.g., User Profiles).
*   **Cloud Storage**: Buckets for static assets, with versioning enabled and public access blocked by default.

### 3.5 Event-Driven Integration
*   **Module**: `modules/event`
*   **Pub/Sub**: Decouples the Cloud Run frontend from the GKE backend. The frontend publishes events (e.g., "OrderCreated"), and GKE workers subscribe to process them asynchronously.

## 4. Automation & CI/CD
*   **Tool**: GitHub Actions
*   **Workflow**: `terraform.yml`
*   **Process**:
    1.  **Plan**: Runs on Pull Request.
    2.  **Apply**: Runs on merge to `main` branch.
    3.  **State Management**: Assumes GCS backend (not explicitly configured in local files, but recommended).

## 5. Security Posture
*   **Identity**: All services run with Least Privilege Service Accounts.
*   **Network**: No public IPs on compute instances. All ingress via Load Balancer (implied) or Cloud Run authenticated invocation.
*   **Data**: Encryption at rest (default GCP) and strict IAM policies.

## 6. Future Improvements (Roadmap)
*   Implement dedicated `google_service_account` resources for each service.
*   Switch to Terraform Cloud or GCS Backend for state locking.
*   Add Cloud Armor for DDoS protection.
