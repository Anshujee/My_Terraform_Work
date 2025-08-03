# this code is written for creating a VPC with  public subnets and  private subnets
# with an EC2 instance in the public subnet

provider "aws"  {
    region = "us-east-1" # Specify the AWS region, can be changed as needed

}

resource "aws_vpc" "test_vpc" {
    cidr_block = "10.0.0.0/16" # Example CIDR block for the VP
}
resource "aws_key_pair" "new_key" {
  key_name   = "my_key_pair_1"
  public_key = file("/Users/anshujee/Downloads/AWS/my_key_pair.pub")
}

resource "aws_subnet" "my_sub" {
    vpc_id     = aws_vpc.test_vpc.id
    cidr_block = "10.0.0.0/24" # Example CIDR block for the subnet
    availability_zone = "us-east-1a" # Specify the availability zone, can be changed as needed
    map_public_ip_on_launch = true
  
}
resource "aws_internet_gateway" "my_igw" {
    vpc_id = aws_vpc.test_vpc.id
}
resource "aws_route_table" "my_route_table" {
    vpc_id = aws_vpc.test_vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
    }
}
resource "aws_route_table_association" "my-rta" {
    subnet_id      = aws_subnet.my_sub.id
    route_table_id = aws_route_table.my_route_table.id
  
}
resource "aws_security_group" "my_sg" {
    name = "my_sg" # Name for the security group
    vpc_id = aws_vpc.test_vpc.id
    description = "Security group for my EC2 instance"

  ingress {
    description = "HTTP from VPC"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "server" {
    ami          = "ami-020cba7c55df1f615" # Replace with a valid AMI ID for your region
    instance_type = "t2.micro" # Example instance type, can be changed as needed
    subnet_id    = aws_subnet.my_sub.id # Reference to the subnet created above
    key_name     = aws_key_pair.new_key.key_name
    vpc_security_group_ids = [aws_security_group.my_sg.id] # Reference to the key pair created above 
     # Reference to the security group created above
 
 connection {
   type = "ssh"
   user = "ubuntu"
    private_key = file("/Users/anshujee/Downloads/AWS/my_key_pair.pem") # Path to your private key file
    host = self.public_ip # Use the public IP of the instance for SSH connection
 }
 # File provisioner to copy a file from local to the remote EC2 instance
  provisioner "file" {
    source      = "app.py"  # Replace with the path to your local file
    destination = "/home/ubuntu/app.py"  # Replace with the path on the remote instance
  }

  provisioner "remote-exec" {
    inline = [
      "echo 'Hello from the remote instance'",
      "sudo apt update -y",  # Update package lists (for ubuntu)
      "sudo apt-get install -y python3-pip",  # Example package installation
      "cd /home/ubuntu",
      "sudo pip3 install flask",
      "sudo python3 app.py",
    ]
  }
}
 

 