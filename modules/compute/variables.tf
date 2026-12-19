variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC (from the network module)"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs in two AZs for the ALB and the Auto Scaling Group"
  type        = list(string)
}

variable "s3_prefix_list_id" {
  description = "S3 prefix list ID; instances may only send traffic to S3 (dnf repositories)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type (t3.micro keeps the cost minimal)"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum number of instances (one per AZ for high availability)"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Number of instances at start"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of instances the ASG may scale out to"
  type        = number
  default     = 6
}

variable "target_requests_per_instance" {
  description = "Target-tracking value: ALB requests per instance per minute"
  type        = number
  default     = 1000
}
