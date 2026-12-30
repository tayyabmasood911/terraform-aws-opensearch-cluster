terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_vpc" "example" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags                 = merge(var.tags, { Name = "${var.domain_name}-vpc" })
}

resource "aws_subnet" "private" {
  count             = 3
  vpc_id            = aws_vpc.example.id
  cidr_block        = cidrsubnet(var.vpc_cidr, 8, count.index + 10)
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags              = merge(var.tags, { Name = "${var.domain_name}-private-${count.index + 1}" })
}

resource "aws_kms_key" "opensearch" {
  description             = "CMK for OpenSearch encryption at rest"
  deletion_window_in_days = 30
  enable_key_rotation     = true
  tags                    = var.tags
}

module "opensearch" {
  source = "../../"

  aws_region              = var.aws_region
  environment             = var.environment
  domain_name             = var.domain_name
  vpc_id                  = aws_vpc.example.id
  subnet_ids              = aws_subnet.private[*].id
  allowed_cidr_blocks     = [var.vpc_cidr]
  kms_key_arn             = aws_kms_key.opensearch.arn
  master_user_name        = var.master_user_name
  master_user_password    = var.master_user_password
  availability_zone_count = 3
  instance_count          = 3
  tags                    = var.tags
}
