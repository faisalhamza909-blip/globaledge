output "alb_arn" {
  description = "ARN of the internal ALB (CloudFront VPC origin target)"
  value       = aws_lb.web.arn
}

output "alb_dns_name" {
  description = "Internal DNS name of the ALB (resolvable only inside the VPC)"
  value       = aws_lb.web.dns_name
}

output "alb_arn_suffix" {
  description = "ALB ARN suffix for CloudWatch metrics"
  value       = aws_lb.web.arn_suffix
}

output "alb_security_group_id" {
  description = "ALB security group; the edge module adds the CloudFront ingress rule"
  value       = aws_security_group.alb.id
}

output "target_group_arn_suffix" {
  description = "Target group ARN suffix for CloudWatch metrics"
  value       = aws_lb_target_group.web.arn_suffix
}

output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = aws_autoscaling_group.web.name
}
