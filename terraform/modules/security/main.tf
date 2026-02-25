resource "aws_security_group" "bastion_sg" {
  name   = "bastion-sg"
  vpc_id = var.app_vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.your_ip]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
#frontend Nginx SG
resource "aws_security_group" "nginx_sg" {
  name   = "nginx-sg"
  vpc_id = var.app_vpc_id
}
#Backend Tomcat SG
resource "aws_security_group" "tomcat_sg" {
  name   = "tomcat-sg"
  vpc_id = var.app_vpc_id
}
#RDS SG
resource "aws_security_group" "rds_sg" {
  name   = "rds-sg"
  vpc_id = var.app_vpc_id
}
# Allow Tomcat --> RDS
resource "aws_security_group_rule" "rds_from_tomcat" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  security_group_id        = aws_security_group.rds_sg.id
  source_security_group_id = aws_security_group.tomcat_sg.id
}
# Allow Nginx --> Tomcat
resource "aws_security_group_rule" "tomcat_from_nginx" {
  type                     = "ingress"
  from_port                = 8080
  to_port                  = 8080
  protocol                 = "tcp"
  security_group_id        = aws_security_group.tomcat_sg.id
  source_security_group_id = aws_security_group.nginx_sg.id
}
# Allow Bastion --> Tomcat (SSH)
resource "aws_security_group_rule" "ssh_to_tomcat" {
  type                     = "ingress"
  from_port                = 22
  to_port                  = 22
  protocol                 = "tcp"
  security_group_id        = aws_security_group.tomcat_sg.id
  source_security_group_id = aws_security_group.bastion_sg.id
}