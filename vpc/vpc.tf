provider "aws" {
	region = "ap-south-1"
}

#VPC
resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/22"

  tags = {
    Name = "task_vpc"
  }
}

#SUBNET1
resource "aws_subnet" "subnet1" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.0.0/24"
  availability_zone = "ap-south-1a"

  tags = {
    Name = "sub1"
  }
}

#SUBNET2
resource "aws_subnet" "subnet2" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.1.0/24"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "sub2"
  }
}


#SUBNET3
resource "aws_subnet" "subnet3" {
  vpc_id     = aws_vpc.main.id
  cidr_block = "10.0.2.0/23"
  availability_zone = "ap-south-1b"

  tags = {
    Name = "sub3"
  }
}

#IGW
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "igw"
  }
}

#RT
resource "aws_route_table" "rt1" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
tags = {
    Name = "rt1"
  }
}

#RTA1
resource "aws_route_table_association" "rta1" {
  subnet_id      = aws_subnet.subnet1.id
  route_table_id = aws_route_table.rt1.id
}

#RTA2
resource "aws_route_table_association" "rta2" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.rt1.id
}


#INSTANCE
resource "aws_instance" "insatnce" {
  ami           = "ami-0e38835daf6b8a2b9"
  instance_type = "t3.micro"
  key_name      = "terraform"
  availability_zone = "ap-south-1a"

  subnet_id = aws_subnet.subnet1.id

  tags = {
    Name = "dummy"
  }
}
