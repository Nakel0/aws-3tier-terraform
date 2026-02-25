output "app_vpc_id" {
  value = aws_vpc.app_vpc.id
}


output "public_subnets" {
  value = [
    aws_subnet.app_public_1.id,
    aws_subnet.app_public_2.id
  ]
}

output "private_subnets" {
  value = [
    aws_subnet.app_private_1.id,
    aws_subnet.app_private_2.id
  ]
}