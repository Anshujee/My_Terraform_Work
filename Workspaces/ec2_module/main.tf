provider "aws" {
  region = "us-east-1"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  
}
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = string
  
}
resource "aws_vpc" "default" {
    cidr_block = "10.0.0.0/16"
  
}
resource "aws_subnet" "default" {
  vpc_id = aws_vpc.default.id
  cidr_block = "10.0.0.0/24"
}

resource "aws_instance" "ec2_instance_for_Workspace_example" {
  ami           = var.ami_id
  instance_type = var.instance_type
    subnet_id     = aws_subnet.default.id

}