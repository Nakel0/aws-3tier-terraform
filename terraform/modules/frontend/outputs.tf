output "public_nlb_dns" {
  value = aws_lb.public_nlb.dns_name
}