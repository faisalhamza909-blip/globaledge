variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC that holds the internal ALB"
  type        = string
}

variable "alb_arn" {
  description = "ARN of the internal ALB (target of the CloudFront VPC origin)"
  type        = string
}

variable "alb_dns_name" {
  description = "Internal DNS name of the ALB"
  type        = string
}

variable "alb_security_group_id" {
  description = "ALB security group; this module adds the inbound rule from CloudFront"
  type        = string
}

variable "site_dir" {
  description = "Local folder with static/ assets and maintenance/index.html"
  type        = string
}

variable "price_class" {
  description = "CloudFront price class (PriceClass_All = every edge location worldwide, R2)"
  type        = string
  default     = "PriceClass_All"
}
