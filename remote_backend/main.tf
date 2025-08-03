provider "aws" {
  region = "us-east-1" 
}

resource "aws_instance" "ec2_remote_instance_with_remote_backend" {
  ami           = "ami-020cba7c55df1f615"
  instance_type = "t2.micro"
  associate_public_ip_address = true

  tags = {
    Name = "EC2withRemotebackend"
  }
  
}


resource "aws_s3_bucket" "tfstate_bucket" {
  bucket = "anshujee-terraform-state-bucket"
    

  tags = {
    Name        = "anshujee-terraform-state-bucket"
    Environment = "Test_Remote_Backend"
  }
  
}
resource "aws_dynamodb_table" "terraform_lock_table" {
  name         = "terraform-lock-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name        = "terraform-lock-table"
    Environment = "Test_Remote_Backend"
  }
  
}

