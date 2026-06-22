terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1" #region singapore
  profile = "cloud-adminbrr" #aws cli profile
}

#vpc
resource "aws_vpc" "cloudbrr_vpc" {
    cidr_block = "10.0.0.0/16"
    enable_dns_hostnames = true
    enable_dns_support = true

    tags = {
      Name = "Brr-VPC"
    }
}

#internet gateway
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.cloudbrr_vpc.id

    tags = {
        Name = "Brr-IGW"
    }
}

#public_subnet
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.cloudbrr_vpc.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "ap-southeast-1a" #singapore
    map_public_ip_on_launch = true

    tags = {
        Name = "Brr-Public-Subnet"
    }
}

#public route table - outbound to igw
resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.cloudbrr_vpc.id

    route {
        cidr_block = "0.0.0.0/0" #all traffic
        gateway_id = aws_internet_gateway.igw.id
    }

    tags = {
        Name = "Brr-Public-RouteTable"
    }
}

#route table association
resource "aws_route_table_association" "public_assoc" {
    subnet_id = aws_subnet.public_subnet.id
    route_table_id = aws_route_table.public_rt.id

}


