

# public NLB 
resource "aws_lb" "public_nlb" {
  name               = "nginx-nlb"
  internal           = false
  load_balancer_type = "network"
  subnets            = var.public_subnets
}

resource "aws_lb_target_group" "nginx_tg" {
  name     = "nginx-tg"
  port     = 80
  protocol = "TCP"
  vpc_id = var.vpc_id
}

resource "aws_launch_template" "nginx_lt" {
  name_prefix   = "nginx-"
  image_id      = var.ami_id
  instance_type = "t2.micro"

  vpc_security_group_ids = [var.nginx_sg_id]
}

resource "aws_autoscaling_group" "nginx_asg" {
  desired_capacity = 2
  max_size         = 3
  min_size         = 2

  vpc_zone_identifier = var.public_subnets

  launch_template {
    id      = aws_launch_template.nginx_lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.nginx_tg.arn]
}

resource "aws_lb_listener" "nginx_listener" {
  load_balancer_arn = aws_lb.public_nlb.arn
  port              = 80
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nginx_tg.arn
  }
}