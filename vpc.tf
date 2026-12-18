resource "aws_vpc" "ansible_vpc" {
  cidr_block           = "192.168.0.0/24"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "ansible_vpc"
  }
}

resource "aws_subnet" "ansible_subnet" {
  vpc_id                  = aws_vpc.ansible_vpc.id
  cidr_block              = "192.168.0.0/26"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"

  tags = {
    Name = "ansible_subnet"
  }
}

resource "aws_internet_gateway" "ansible_igw" {
  vpc_id = aws_vpc.ansible_vpc.id

  tags = {
    Name = "ansible_igw"
  }
}

resource "aws_route_table" "ansible_route_table" {
  vpc_id = aws_vpc.ansible_vpc.id

  route {
    gateway_id = aws_internet_gateway.ansible_igw.id
    cidr_block = "0.0.0.0/0"
  }

  tags = {
    Name = "ansible_route_table"
  }
}

resource "aws_route_table_association" "ansible_route_table_association" {
  subnet_id      = aws_subnet.ansible_subnet.id
  route_table_id = aws_route_table.ansible_route_table.id
}


