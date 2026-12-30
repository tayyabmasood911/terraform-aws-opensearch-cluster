# Complete Example — AWS OpenSearch Multi-AZ Cluster

This example provisions a dedicated VPC, three private subnets across Availability Zones, a customer-managed KMS key, and passes them into the root `terraform-aws-opensearch-cluster` module.

## Usage

```bash
export TF_VAR_master_user_password='REPLACE_WITH_STRONG_PASSWORD'
terraform init
terraform plan
terraform apply
```

> **Security Note:** Never commit `master_user_password` to version control or `.tfvars` files. The module's default `aws_opensearch_domain_policy` allows `AWS = "*"` inside the VPC and relies on the security group and Fine-Grained Access Control (FGAC); restrict the resource policy further if required by your compliance standards.
