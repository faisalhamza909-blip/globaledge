terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # bucket name etc. comes from backend.hcl
  backend "s3" {}
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "GlobalEdge"
      ManagedBy = "Terraform"
    }
  }
}

module "network" {
  source = "./modules/network"

  name            = var.name
  vpc_cidr        = var.vpc_cidr
  private_subnets = var.private_subnets
}

module "compute" {
  source = "./modules/compute"

  name               = var.name
  vpc_id             = module.network.vpc_id
  private_subnet_ids = module.network.private_subnet_ids
  s3_prefix_list_id  = module.network.s3_prefix_list_id
}

module "edge" {
  source = "./modules/edge"

  name                  = var.name
  vpc_id                = module.network.vpc_id
  alb_arn               = module.compute.alb_arn
  alb_dns_name          = module.compute.alb_dns_name
  alb_security_group_id = module.compute.alb_security_group_id
  site_dir              = "${path.root}/site"
}

module "monitoring" {
  source = "./modules/monitoring"

  name                    = var.name
  alarm_email             = var.alarm_email
  alb_arn_suffix          = module.compute.alb_arn_suffix
  target_group_arn_suffix = module.compute.target_group_arn_suffix
  asg_name                = module.compute.asg_name
}
