output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}

output "environment" {
  description = "Current environment"
  value       = var.environment
}

output "vpc_id" {
  description = "ID of the development VPC"
  value       = module.networking.vpc_id
}

output "subnet_ids" {
  description = "Subnet IDs in the development VPC"
  value       = module.networking.subnet_ids
}

output "internet_gateway_id" {
  description = "ID of the development Internet Gateway"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "ID of the development public route table"
  value       = module.networking.public_route_table_id
}

output "private_app_route_table_id" {
  description = "ID of the private app route table"
  value       = module.networking.private_app_route_table_id
}

output "private_db_route_table_id" {
  description = "ID of the private db route table"
  value       = module.networking.private_db_route_table_id
}