variable "private_subnets" {
  type = list(string)
}

variable "tomcat_sg_id" {
  type = string
}

variable "ami_id" {
  type = string
}

variable "vpc_id" {
  type = string
}