output "alb_sg_id" {
  description = "ID du SG du Load Balancer"
  value       = aws_security_group.alb.id
}

output "app_sg_id" {
  description = "ID du SG applicatif"
  value       = aws_security_group.app.id
}

output "db_sg_id" {
  description = "ID du SG de la base de données"
  value       = aws_security_group.db.id
}

output "instance_profile_name" {
  description = "Nom du profil IAM des instances"
  value       = data.aws_iam_instance_profile.app.name
}
