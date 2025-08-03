# this terraform will create ec2 instances in multiple regions.

provider "aws" {
    alias = "us-east"
  region = "us-east-1"
}
provider "aws" {
  alias  = "us-west"
  region = "us-west-2"
}
provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}

resource "aws_instance" "test_instance_us_east" {
  ami           = "ami-020cba7c55df1f615" # Example AMI, replace with a valid one
  instance_type = "t2.micro"
  tags = {
    Name = "TestInstanceinUS-East"
    provider = "aws.us-east"
  }
}
resource "aws_instance" "test_instance_us_west" {
  provider = aws.us-west
  ami           = "ami-05f991c49d264708f" # Example AMI, replace with a valid one
  instance_type = "t2.micro"
  tags = {
    Name = "TestInstanceinUS-West"
    provider = "aws.us-west"
  }
}
resource "aws_instance" "test_instance_mumbai" {
  provider = aws.mumbai
  ami           = "ami-0f918f7e67a3323f0" # Example AMI, replace with a valid one
  instance_type = "t2.micro"
  subnet_id = "subnet-03ad9edf63697a67d"
  tags = {
    Name = "TestInstanceinMumbai"
    provider = "aws.mumbai"
  }
}