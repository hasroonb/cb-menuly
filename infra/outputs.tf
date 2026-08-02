output "vpc_id" {
  value = module.networking.vpc_id
}

output "alb_url" {
  value = "http://${module.networking.alb_dns_name}"
}
output "db_endpoint" {
  value = module.rds.db_endpoint
}