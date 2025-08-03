provider "aws" {
    region = "us-east-1"
}
resource "aws_instance" "test_instance" {
    ami           = "ami-020cba7c55df1f615" # Example AMI, replace with a valid one
    instance_type = "t2.micro"
    tags = {
        Name = "TestInstance"
    }
  
}