output "id" {
  description = "The API identifier."
  value       = try(aws_apigatewayv2_api.this[0].id, null)
}

output "arn" {
  description = "The ARN of the API."
  value       = try(aws_apigatewayv2_api.this[0].arn, null)
}

output "api_endpoint" {
  description = "The default endpoint URI for the API."
  value       = try(aws_apigatewayv2_api.this[0].api_endpoint, null)
}

output "execution_arn" {
  description = "The execution ARN used to grant Lambda invoke permissions."
  value       = try(aws_apigatewayv2_api.this[0].execution_arn, null)
}
