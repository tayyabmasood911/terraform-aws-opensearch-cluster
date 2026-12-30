output "domain_arn" {
  description = "ARN of the created OpenSearch domain"
  value       = module.opensearch.domain_arn
}

output "domain_endpoint" {
  description = "Endpoint for index and search requests"
  value       = module.opensearch.domain_endpoint
}

output "dashboard_endpoint" {
  description = "Endpoint for OpenSearch Dashboards"
  value       = module.opensearch.dashboard_endpoint
}

output "vpc_id" {
  description = "ID of the example VPC"
  value       = aws_vpc.example.id
}
