output "Public_IP" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.test_instance.public_ip 
}
output "Instance_ID" {
  description = "ID of the created EC2 instance"
  value       = aws_instance.test_instance.id
}
output "VPC_ID" {
  description = "ID of the created VPC"
  value       = aws_vpc.test_vpc.id
}
output "Subnet_ID" {
  description = "ID of the created subnet"
  value       = aws_subnet.subnet_main.id
}