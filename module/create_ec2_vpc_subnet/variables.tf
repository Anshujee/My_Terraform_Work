variable "ami_value" {
  description = "AMI ID for the EC2 instance"
  type        = string

}
variable "instance_type_value" {
  description = "Instance type for the EC2 instance"
  type        = string
}   
variable "cidr_block_vpc" {
    description = "CIDR block for the VPC"
    type        = string
}
variable "vpc_name" {
    description = "Name for the VPC"
    type        = string
}
variable "subnet_cidr_block" {
    description = "CIDR block for the subnet"
    type        = string
}
variable "availability_zone" {
    description = "Availability zone for the subnet"
    type        = string  
}
variable "subnet_name" {
    description = "Name for the subnet"
    type        = string
}

variable "ec2_name" {
    description = "Name for the EC2 instance"
    type        = string

}

