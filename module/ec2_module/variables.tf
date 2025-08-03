variable "cidr_block_vpc" { 
    description = "value for VPC CIDR block"
    type        = string
}
variable "subnet_cidr_block" { 
    description = "value for Subnet CIDR block"
    type        = string
  
}
variable "ami_value" { 
    description = "value for AMI ID"
    type        = string
}
variable "instance_value" { 
    description = "value for EC2 instance type"
    type        = string
}