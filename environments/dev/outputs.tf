output "vpc_id" {
  value = module.network.vpc_id
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "private_app_subnet_ids" {
  value = module.network.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  value = module.network.private_db_subnet_ids
}
output "alb_dns_name" {
  value = module.load_balancer.alb_dns_name
}
output "asg_name" {
  value = module.compute.asg_name
}
output "db_endpoint" {
  value = module.database.db_endpoint
}
output "storage_bucket_name" {
  value = module.storage.bucket_name
}
