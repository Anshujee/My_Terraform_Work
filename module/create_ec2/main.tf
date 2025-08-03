# This Approch is used to learn Modular approch in Terraform. 
# What is Modular Approach in Terraform?
# Modular approach in Terraform involves organizing your Terraform code into reusable modules.
# Modules are self-contained packages of Terraform configurations that can be used to create resources.
# This approach promotes code reusability, maintainability, and scalability in your infrastructure as code (IaC) projects.
# In this example, we will create a simple Terraform module that provisions an AWS EC2 instance.

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "test_instance_for_module" {
  ami           = var.ami_id # Example AMI, replace with a valid one
  instance_type = var.instance_type
  


}