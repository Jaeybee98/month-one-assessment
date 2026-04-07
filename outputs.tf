output "vpc_id" {
  description = "The ID of the TechCorp VPC"
  value       = aws_vpc.main.id
}

output "bastion_public_ip" {
  description = "The Public IP of the Bastion Host"
  value       = aws_instance.bastion.public_ip
}

output "alb_dns_name" {
  description = "The URL of the Application Load Balancer"
  value       = aws_lb.web_alb.dns_name
}

output "web_server_private_ips" {
  description = "Private IPs of the Web Servers"
  value       = aws_instance.web[*].private_ip
}

output "db_server_private_ip" {
  description = "Private IP of the Database Server"
  value       = aws_instance.db.private_ip
}
