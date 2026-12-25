# GlobalEdge

Simple hello world website on AWS, built with Terraform.

Requirements:

- highly available
- low latency for visitors worldwide
- backend scales automatically

## Architecture

- CloudFront is the only public entry point (HTTPS)
- static files (CSS, images) come from a private S3 bucket through Origin Access Control and are cached at the edge
- the dynamic page goes through a CloudFront VPC origin to an internal Application Load Balancer
- the ALB sends traffic to EC2 instances (Amazon Linux 2023, Nginx) in an Auto Scaling Group, 2 to 6 instances in two Availability Zones
- scaling uses target tracking on requests per instance
- if the backend returns 5xx errors, CloudFront shows a maintenance page from S3
- VPC with private subnets only, no NAT gateway, S3 gateway endpoint for package installs
- CloudWatch alarms and a dashboard, alerts by email through SNS

Region: eu-north-1 (Stockholm)

## Structure

    bootstrap/            state bucket and budget (applied once)
    modules/network/      VPC, private subnets, S3 endpoint
    modules/compute/      launch template, internal ALB, Auto Scaling Group
    modules/edge/         CloudFront, VPC origin, S3 bucket
    modules/monitoring/   SNS topic, alarms, dashboard
    site/                 static files and maintenance page

## Deploy

Needs Terraform 1.10 or newer and AWS credentials configured.

1. Bootstrap (only once):

   cd bootstrap
   cp terraform.tfvars.example terraform.tfvars # add your email
   terraform init
   terraform apply

2. Main stack:

   cd ..
   cp backend.hcl.example backend.hcl # add the bucket name from step 1
   cp terraform.tfvars.example terraform.tfvars # add your email
   terraform init -backend-config=backend.hcl
   terraform apply

3. Open the `cloudfront_url` from the output and confirm the SNS email.

4. Remove everything again:

   terraform destroy
