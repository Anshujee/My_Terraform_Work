provider "aws" {
  region = "us-east-1"
  
}
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}
variable "instance_type" {
  description = "Type of EC2 instance"
  type        = map(string)
  default = {
    "dev" = "t2.micro"
    "prod" = "t2.xlarge"
    "stage" = "t2.medium"
  }

}

module "ec2_instance" {
    source        = "/Users/anshujee/Work/Learn_Terraform/Tf_Basic/Workspaces/ec2_module"
    ami_id        = var.ami_id
    instance_type = lookup (var.instance_type, terraform.workspace, "t2.micro")
}
