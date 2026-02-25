


# private NLB
resource "aws_lb" "private_nlb" {
  name               = "tomcat-nlb"
  internal           = true
  load_balancer_type = "network"
  subnets            = var.private_subnets
}
# Target group
resource "aws_lb_target_group" "tomcat_tg" {
  name     = "tomcat-tg"
  port     = 8080
  protocol = "TCP"
  vpc_id = var.vpc_id
}
#launch Template
resource "aws_launch_template" "tomcat_lt" {
  name_prefix   = "tomcat-"
  image_id      = var.ami_id
  instance_type = "t2.micro"

  vpc_security_group_ids = [var.tomcat_sg_id]
}

# Auto scaling group 
resource "aws_autoscaling_group" "tomcat_asg" {
  desired_capacity = 2
  max_size         = 3
  min_size         = 2

  vpc_zone_identifier = var.private_subnets

  launch_template {
    id      = aws_launch_template.tomcat_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tomcat_tg.arn]
}
