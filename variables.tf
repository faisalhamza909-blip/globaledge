variable "region" {
  description = "AWS region for the stack"
  type        = string
  default     = "eu-north-1"
}

variable "name" {
  description = "Name prefix for resources"
  type        = string
  default     = "globaledge"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "private_subnets" {
  description = "Map of Availability Zone to private subnet CIDR"
  type        = map(string)
  default = {
    "eu-north-1a" = "10.0.1.0/24"
    "eu-north-1b" = "10.0.2.0/24"
  }
}

variable "alarm_email" {
  description = "E-mail address that receives the alarm notifications"
  type        = string
  sensitive   = true
}
