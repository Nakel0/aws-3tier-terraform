variable "private_subnets" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "rds_sg_id" {
  description = "RDS security group ID"
}

variable "db_username" {
  default = "admin"
}

variable "db_password" {
  sensitive = true
}