variable "aws_region" {
  type        = string
  description = "AWS region to deploy the example OpenSearch cluster"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Deployment environment label"
  default     = "staging"
}

variable "domain_name" {
  type        = string
  description = "Unique OpenSearch domain name"
  default     = "example-search-cluster"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the example VPC"
  default     = "10.20.0.0/16"
}

variable "master_user_name" {
  type        = string
  description = "Master administrator username for OpenSearch FGAC"
  default     = "admin"
}

variable "master_user_password" {
  type        = string
  description = "Master administrator password (supply via TF_VAR_master_user_password; minimum 8 chars with upper, lower, digit, and symbol)"
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "Tags applied to all created resources"
  default = {
    Project = "opensearch-cluster-example"
    Owner   = "platform-team"
  }
}
