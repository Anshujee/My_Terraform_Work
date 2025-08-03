resource "aws_vpc" "myvpc1" {
    cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "mysub1" {
    vpc_id = aws_vpc.myvpc1.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true

}


resource "aws_subnet" "mysub2" {
    vpc_id = aws_vpc.myvpc1.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1b"
    map_public_ip_on_launch = true

}


resource "aws_internet_gateway" "myigw1" {
    vpc_id = aws_vpc.myvpc1.id  
}
resource "aws_route_table" "myrt" {
    vpc_id = aws_vpc.myvpc1.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw1.id
  }
}

resource "aws_route_table_association" "myrta1" {
    subnet_id = aws_subnet.mysub1.id
    route_table_id = aws_route_table.myrt.id
  
}
resource "aws_route_table_association" "myrta2" {
    subnet_id = aws_subnet.mysub2.id
    route_table_id = aws_route_table.myrt.id
  
}
resource "aws_security_group" "mysg" {
    name = "WebServerSG"
    description = "Allow HTTP and SSH traffic"
    vpc_id = aws_vpc.myvpc1.id

    ingress {
        description = "Allow HTTP traffic"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

     }  
    
    ingress  {
        description = "Allow SSH traffic"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        }  
    egress {
        from_port = 0
        to_port   = 0
        protocol  = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }
}
resource "aws_s3_bucket" "mybucket" {
    bucket = "anshu-s3-bucket-24051988" # Ensure this bucket name is globally unique
     
}
resource "aws_instance" "web_server1" {
    ami           = "ami-0f918f7e67a3323f0" # Replace with a valid AMI ID for your region
    instance_type = "t2.micro"
    subnet_id     = aws_subnet.mysub1.id
    vpc_security_group_ids = [aws_security_group.mysg.id]
    user_data_base64       = base64encode(file("userdata.sh"))
    
    tags = {
        Name = "WebServer1"
    }
}

resource "aws_instance" "web_server2" {
    ami           = "ami-0f918f7e67a3323f0" # Replace with a valid AMI ID for your region
    instance_type = "t2.micro"
    subnet_id     = aws_subnet.mysub2.id
    vpc_security_group_ids = [aws_security_group.mysg.id]
    user_data_base64       = base64encode(file("userdata1.sh"))
    
    tags = {
        Name = "WebServer2"
    }
  
}
#create alb
resource "aws_alb" "myalb" {
    name               = "my-alb"
    internal           = false
    load_balancer_type = "application"
    security_groups    = [aws_security_group.mysg.id]
    subnets            = [aws_subnet.mysub1.id, aws_subnet.mysub2.id]

    # enable_deletion_protection = false

    tags = {
        Name = "MyALB"
    }
}
resource "aws_alb_target_group" "mytg" {
    name     = "my-target-group"
    port     = 80
    protocol = "HTTP"
    vpc_id   = aws_vpc.myvpc1.id

    health_check {
        path = "/"
        port = "traffic-port"
    }
}
resource "aws_lb_target_group_attachment" "attach1" {
    target_group_arn = aws_alb_target_group.mytg.arn
    target_id        = aws_instance.web_server1.id
    port             = 80
  
}
resource "aws_lb_target_group_attachment" "attach2" {
    target_group_arn = aws_alb_target_group.mytg.arn
    target_id        = aws_instance.web_server2.id
    port             = 80
  
}
resource "aws_lb_listener" "listner" {
    load_balancer_arn = aws_alb.myalb.arn
    port              = 80
    protocol          = "HTTP"

    default_action {
        type             = "forward"
        target_group_arn = aws_alb_target_group.mytg.arn
    }
  
}
output "loadbalancerdns" {
    value = aws_alb.myalb.dns_name
  
}