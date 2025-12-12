variable "project_id" { type = string }
variable "region" { type = string }
variable "vpc_id" { type = string }

variable "db_name" {
  type    = string
  default = "main-db"
}
