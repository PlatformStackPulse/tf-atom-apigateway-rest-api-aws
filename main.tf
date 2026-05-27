resource "aws_api_gateway_rest_api" "this" {
  count = module.this.enabled ? 1 : 0

  name        = module.this.id
  description = var.description

  endpoint_configuration {
    types = [var.endpoint_type]
  }

  tags = module.this.tags
}
