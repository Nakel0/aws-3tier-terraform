output "bastion_sg_id" {
  value = aws_security_group.bastion_sg.id
}

output "nginx_sg_id" {
  value = aws_security_group.nginx_sg.id
}

output "tomcat_sg_id" {
  value = aws_security_group.tomcat_sg.id
}

output "rds_sg_id" {
  value = aws_security_group.rds_sg.id
}