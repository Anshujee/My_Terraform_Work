# This terraform script is used to create a VPC and Subnet in AWS region ap-south-1 and then create an EC2 instance in that subnet.

provider "aws" {
  region = "ap-south-1"
}   
# Create a VPC
resource "aws_vpc" "test_vpc" {
    cidr_block = var.cidr_block_vpc
    tags = {
        Name = var.vpc_name
    }
}
resource "aws_subnet" "subnet_main" {
  vpc_id     = aws_vpc.test_vpc.id
  cidr_block = var.subnet_cidr_block
  availability_zone = var.availability_zone # Specify the availability zone
  tags = {
    Name = var.subnet_name
  }
}
resource "aws_instance" "test_instance" {
    ami           = var.ami_value # Example AMI, replace with a valid one
    instance_type = var.instance_type_value
    subnet_id     = aws_subnet.subnet_main.id
    associate_public_ip_address = true
   
    tags = {
        Name = var.ec2_name
    }
  
}