output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.this.cidr_block
}

output "private_subnet_ids" {
  description = "IDs of the private subnets, one per AZ"
  value       = [for s in aws_subnet.private : s.id]
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value       = [for rt in aws_route_table.private : rt.id]
}

output "s3_prefix_list_id" {
  description = "Managed prefix list of S3 IP ranges in this region (used to allow instance egress to S3 only)"
  value       = aws_vpc_endpoint.s3.prefix_list_id
}

output "internet_gateway_id" {
  description = "ID of the (unrouted) Internet Gateway required by CloudFront VPC origins"
  value       = aws_internet_gateway.this.id
}
