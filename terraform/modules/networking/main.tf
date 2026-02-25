########################
# VPCs
########################

resource "aws_vpc" "app_vpc" {
  cidr_block           = var.app_vpc_cidr
  enable_dns_hostnames = true
}



########################
# Subnets (Multi-AZ)
########################

resource "aws_subnet" "app_public_1" {
  vpc_id                  = aws_vpc.app_vpc.id
  cidr_block              = "172.32.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "app_public_2" {
  vpc_id                  = aws_vpc.app_vpc.id
  cidr_block              = "172.32.2.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
}

resource "aws_subnet" "app_private_1" {
  vpc_id            = aws_vpc.app_vpc.id
  cidr_block        = "172.32.10.0/24"
  availability_zone = "us-east-1a"
}

resource "aws_subnet" "app_private_2" {
  vpc_id            = aws_vpc.app_vpc.id
  cidr_block        = "172.32.20.0/24"
  availability_zone = "us-east-1b"
}

########################
# Internet Gateway
########################

resource "aws_internet_gateway" "app_igw" {
  vpc_id = aws_vpc.app_vpc.id
}

########################
# NAT Gateway
########################

resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.app_public_1.id
}

########################
# Public Route Table
########################

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.app_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.app_igw.id
  }
}

########################
# Private Route Table
########################

resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.app_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat.id
  }
}
# Public subnets --> public route table
resource "aws_route_table_association" "public_assoc_1" {
  subnet_id      = aws_subnet.app_public_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  subnet_id      = aws_subnet.app_public_2.id
  route_table_id = aws_route_table.public_rt.id
}

# Private subnets --> private route table
resource "aws_route_table_association" "private_assoc_1" {
  subnet_id      = aws_subnet.app_private_1.id
  route_table_id = aws_route_table.private_rt.id
}

resource "aws_route_table_association" "private_assoc_2" {
  subnet_id      = aws_subnet.app_private_2.id
  route_table_id = aws_route_table.private_rt.id
}