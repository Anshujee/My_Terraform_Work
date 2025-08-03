provider "aws" {
  region = "us-east-1"
}
resource "aws_vpc" "vpc_for_test" { 
    cidr_block = var.cidr_block_vpc

}
resource "aws_subnet" "subnet_for_test" {
  vpc_id     = aws_vpc.vpc_for_test.id
  cidr_block = var.subnet_cidr_block
}
resource "aws_instance" "ec2_instance_for_test" {
    ami           = var.ami_value # Example AMI, replace with a valid one
    instance_type = var.instance_value
    subnet_id     = aws_subnet.subnet_for_test.id
    associate_public_ip_address = true
}