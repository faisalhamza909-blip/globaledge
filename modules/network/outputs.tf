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

output "internet_gateway_id" {
  description = "ID of the (unrouted) Internet Gateway required by CloudFront VPC origins"
  value       = aws_internet_gateway.this.id
}
