output "state_bucket_name" {
  description = "Name of the S3 bucket holding the main stack's Terraform state"
  value       = aws_s3_bucket.state.bucket
}

output "budget_name" {
  description = "Name of the monthly cost budget"
  value       = aws_budgets_budget.monthly.name
}
