output "Public_IP" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.ec2_instance_for_test.public_ip
}
output "VPC_ID" {
  description = "ID of the created VPC"
  value       = aws_vpc.vpc_for_test.id
}
output "Subnet_ID" {
  description = "ID of the created Subnet"
  value       = aws_subnet.subnet_for_test.id
}
output "Instance_ID" {
  description = "ID of the created EC2 instance"
  value       = aws_instance.ec2_instance_for_test.id
}
