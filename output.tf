output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}

output "web_subnet_ids" {
  value       = aws_subnet.main[*].id
  description = "The IDs of the web subnets"
}

output "app_subnet_ids" {
  value       = aws_subnet.app[*].id
  description = "The IDs of the app subnets"
}
output "db_subnet_ids" {
  value       = aws_subnet.db[*].id
  description = "The IDs of the db subnets"
}

output "web_url" {
  description = "Public HTTP address of the web load balancer"
  value       = "http://${aws_lb.web.dns_name}"
}

output "database_endpoint" {
  description = "Private address of the PostgreSQL database"
  value       = aws_db_instance.main.address
}

output "database_port" {
  description = "PostgreSQL port"
  value       = aws_db_instance.main.port
}
