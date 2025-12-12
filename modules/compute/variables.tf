variable "project_id" { type = string }
variable "region" { type = string }

variable "cluster_name" {
  type    = string
  default = "autopilot-cluster-1"
}

variable "network_name" { type = string }
variable "subnet_name" { type = string }

variable "service_name" {
  type    = string
  default = "hello-service"
}
