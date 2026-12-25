output "vpc_id" {
  description = "ID of the GlobalEdge VPC"
  value       = module.network.vpc_id
}

output "private_subnet_ids" {
  description = "IDs of the private subnets (one per AZ)"
  value       = module.network.private_subnet_ids
}

output "alb_dns_name" {
  description = "Internal DNS name of the ALB (not reachable from the internet)"
  value       = module.compute.alb_dns_name
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = module.compute.asg_name
}

output "cloudfront_url" {
  description = "Public HTTPS URL of the site"
  value       = module.edge.cloudfront_url
}

output "static_bucket_name" {
  description = "Private S3 bucket with static assets and the maintenance page"
  value       = module.edge.static_bucket_name
}

output "dashboard_url" {
  description = "Console URL of the CloudWatch dashboard"
  value       = module.monitoring.dashboard_url
}
