resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16" # replace with your actual VPC CIDR

  tags = {
    Name = "dev-vpc"
  }
}


resource "aws_vpc" "example1" {
  cidr_block = "10.0.0.0/16" # replace with your actual VPC CIDR

  tags = {
    Name = "Green-vpc"
  }
}


resource "aws_vpc" "example2" {
  cidr_block = "10.0.0.0/16" # replace with your actual VPC CIDR

  tags = {
    Name = "blue-vpc"
  }
}