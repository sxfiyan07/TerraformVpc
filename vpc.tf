# Creating Vpc
resource "aws_vpc" "myvpc" {
  cidr_block           = var.cidr
  enable_dns_hostnames = true
  tags = {
    Name = "myvpc"
  }
}


resource "aws_subnet" "publicSub-1" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "172.20.1.0/24"
  availability_zone       = "us-west-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "publicSub-1"
  }
}

resource "aws_subnet" "publicSub-2" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = "172.20.2.0/24"
  availability_zone       = "us-west-1c"
  map_public_ip_on_launch = true

  tags = {
    Name = "publicSub-2"
  }
}

resource "aws_subnet" "privSub-1" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = "172.20.3.0/24"
  availability_zone = "us-west-1a"

  tags = {
    Name = "privSub-1"
  }
}

resource "aws_subnet" "privSub-2" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = "172.20.4.0/24"
  availability_zone = "us-west-1c"

  tags = {
    Name = "privSub-2"
  }
}

resource "aws_internet_gateway" "IGW" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "IGW"
  }
}


resource "aws_route_table" "public-RT" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.IGW.id
  }

  tags = {
    Name = "public-RT"
  }
}

resource "aws_route_table" "private-RT" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.NGW.id # private traffic goes through NAT
  }

  tags = {
    Name = "private-RT"
  }
}

resource "aws_route_table_association" "publicSub-1" {
  subnet_id      = aws_subnet.publicSub-1.id
  route_table_id = aws_route_table.public-RT.id
}

resource "aws_route_table_association" "publicSub-2" {
  subnet_id      = aws_subnet.publicSub-2.id
  route_table_id = aws_route_table.public-RT.id
}

resource "aws_route_table_association" "privSub-1" {
  subnet_id      = aws_subnet.privSub-1.id
  route_table_id = aws_route_table.private-RT.id
}

resource "aws_route_table_association" "privSub-2" {
  subnet_id      = aws_subnet.privSub-2.id
  route_table_id = aws_route_table.private-RT.id
}

resource "aws_eip" "nat-eip" {
  domain = "vpc"

  tags = {
    Name = "nat-eip"
  }
}

resource "aws_nat_gateway" "NGW" {
  allocation_id = aws_eip.nat-eip.id
  subnet_id     = aws_subnet.publicSub-1.id

  tags = {
    Name = "NGW"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.IGW]
}

