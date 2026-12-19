variable "name" {
  description = "Name prefix for resource Name tags"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC"
  type        = string
}

variable "private_subnets" {
  description = "Map of Availability Zone to private subnet CIDR (at least two AZs)"
  type        = map(string)

  validation {
    condition     = length(var.private_subnets) >= 2
    error_message = "At least two private subnets in different AZs are required for high availability."
  }
}
