module "networking" {
  source = "./modules/networking"

  app_vpc_cidr     = "172.32.0.0/16"
  
}

module "security" {
  source = "./modules/security"

  app_vpc_id     = module.networking.app_vpc_id
  your_ip        = var.your_ip
}

module "rds" {
  source = "./modules/rds"

  private_subnets = module.networking.private_subnets
  rds_sg_id       = module.security.rds_sg_id
  db_password     = var.db_password
}

module "backend" {
  source = "./modules/backend"

  private_subnets = module.networking.private_subnets
  tomcat_sg_id    = module.security.tomcat_sg_id
  ami_id          = var.tomcat_ami
  vpc_id          = module.networking.app_vpc_id
}

module "frontend" {
  source = "./modules/frontend"

  public_subnets = module.networking.public_subnets
  nginx_sg_id    = module.security.nginx_sg_id
  ami_id         = var.nginx_ami
  vpc_id         = module.networking.app_vpc_id
}

module "bastion" {
  source = "./modules/bastion"

  public_subnet_id = module.networking.public_subnets[0]
  bastion_sg_id    = module.security.bastion_sg_id
  ami_id           = var.bastion_ami
  key_name         = var.key_name
}