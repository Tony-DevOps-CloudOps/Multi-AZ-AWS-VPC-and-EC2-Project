resource "aws_vpc" "teflon" {
  cidr_block = var.cidr_block

  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name = "maya-vpc"
  }
}

resource "aws_vpc" "tony" {
  cidr_block = var.cidr_block
  provider   = aws.europe

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "Diana-vpc"
  }
}

resource "aws_subnet" "teflon" {
  vpc_id                  = aws_vpc.teflon.id
  cidr_block              = var.pub1_cidr_block
  availability_zone       = var.az
  map_public_ip_on_launch = true

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "Pub-sub"
  }
}

resource "aws_subnet" "teflon1" {
  vpc_id                  = aws_vpc.tony.id
  cidr_block              = var.pub2_cidr_block
  provider                = aws.europe
  availability_zone       = var.az1
  map_public_ip_on_launch = true

  tags = {
    Name = "Pub-sub1"
  }
}

resource "aws_subnet" "teflon2" {
  vpc_id                  = aws_vpc.teflon.id
  cidr_block              = var.pri1_cidr_block
  availability_zone       = var.az
  map_public_ip_on_launch = false

  tags = {
    Name = "Pri-sub1"
  }
}

resource "aws_subnet" "teflon3" {
  vpc_id                  = aws_vpc.tony.id
  cidr_block              = var.pri2_cidr_block
  provider                = aws.europe
  availability_zone       = var.az1
  map_public_ip_on_launch = false

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "Pri-sub2"
  }
}

resource "aws_route_table" "teflon" {
  vpc_id = aws_vpc.teflon.id

  route {
    cidr_block = var.rt_cidr_block
    gateway_id = aws_internet_gateway.teflon.id
  }

  tags = {
    Name = "Maya_rt"
  }
}

resource "aws_route_table" "tony" {
  vpc_id   = aws_vpc.tony.id
  provider = aws.europe

  route {
    cidr_block = var.rt_cidr_block
    gateway_id = aws_internet_gateway.tony.id
  }

  tags = {
    Name = "Diana_rt"
  }
}

resource "aws_internet_gateway" "teflon" {
  vpc_id = aws_vpc.teflon.id

  tags = {
    Name = "Maya_igw"
  }
}

resource "aws_internet_gateway" "tony" {
  vpc_id   = aws_vpc.tony.id
  provider = aws.europe


  tags = {
    Name = "Diana_igw"
  }
}

resource "aws_route_table_association" "teflon" {
  subnet_id      = aws_subnet.teflon.id
  route_table_id = aws_route_table.teflon.id
}

resource "aws_route_table_association" "teflon1" {
  subnet_id      = aws_subnet.teflon1.id
  route_table_id = aws_route_table.tony.id
  provider       = aws.europe
}
