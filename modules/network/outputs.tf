output "vpc_id" {
  description = "ID du VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "IDs des sous-réseaux publics"
  value       = aws_subnet.public[*].id
}

output "private_app_subnet_ids" {
  description = "IDs des sous-réseaux privés applicatifs"
  value       = aws_subnet.private_app[*].id
}

output "private_db_subnet_ids" {
  description = "IDs des sous-réseaux privés base de données"
  value       = aws_subnet.private_db[*].id
}
