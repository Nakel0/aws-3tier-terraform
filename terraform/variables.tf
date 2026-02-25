variable "region" {
  default = "us-east-1"
}

variable "your_ip" {
  description = "Your public IP with /32"
}




variable "tomcat_ami" {
  type = string
}

variable "nginx_ami" {
  description = "Nginx AMI ID"
  type        = string
}

variable "db_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}

variable "bastion_ami" {
  description = "AMI ID for Bastion Host"
  type        = string
}

variable "key_name" {
  description = "EC2 Key Pair Name"
  type        = string
}