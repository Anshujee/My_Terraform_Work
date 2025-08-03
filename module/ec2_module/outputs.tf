output "Public_IP" {
    description = "Public IP address of the EC2 instance"
    value       = aws_instance.ec2_instance_for_test.public_ip  
}