output "cloudfront_url" {
  description = "Public HTTPS URL of the site"
  value       = "https://${aws_cloudfront_distribution.this.domain_name}"
}

output "distribution_id" {
  description = "ID of the CloudFront distribution"
  value       = aws_cloudfront_distribution.this.id
}

output "static_bucket_name" {
  description = "Name of the private S3 bucket for static assets and the maintenance page"
  value       = aws_s3_bucket.static.bucket
}

output "vpc_origin_id" {
  description = "ID of the CloudFront VPC origin pointing at the internal ALB"
  value       = aws_cloudfront_vpc_origin.alb.id
}
