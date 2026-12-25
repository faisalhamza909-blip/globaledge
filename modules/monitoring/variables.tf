variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "alarm_email" {
  description = "E-mail address that receives the alarm notifications"
  type        = string
  sensitive   = true
}

variable "alb_arn_suffix" {
  description = "ALB ARN suffix for CloudWatch metrics"
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target group ARN suffix for CloudWatch metrics"
  type        = string
}

variable "asg_name" {
  description = "Name of the Auto Scaling Group"
  type        = string
}
