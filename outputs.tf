output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "id" {
  description = "ID of the REST API"
  value       = try(aws_api_gateway_rest_api.this[0].id, null)
}

output "arn" {
  description = "ARN of the REST API"
  value       = try(aws_api_gateway_rest_api.this[0].arn, null)
}

output "execution_arn" {
  description = "Execution ARN for invoking the API"
  value       = try(aws_api_gateway_rest_api.this[0].execution_arn, null)
}

output "root_resource_id" {
  description = "Root resource ID of the REST API"
  value       = try(aws_api_gateway_rest_api.this[0].root_resource_id, null)
}
