# Unit Tests — tf-atom-apigateway-rest-api-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# They assert on plan-KNOWN values only (tf-label id string, resource
# counts, input pass-throughs), never on computed arn/id which are
# unknown under a mock provider.
#
# Run:         terraform test -test-directory=tests/unit
# Run verbose: terraform test -test-directory=tests/unit -verbose

mock_provider "aws" {}

variables {
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  description   = "Example REST API for unit tests"
  endpoint_type = "REGIONAL"
}

# ---------------------------------------------------------------------------
# Test: module creates the REST API when enabled (default)
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be 'eg-test-thing' from namespace/stage/name"
  }

  assert {
    condition     = length(aws_api_gateway_rest_api.this) == 1
    error_message = "Exactly one REST API should be planned when enabled"
  }

  assert {
    condition     = aws_api_gateway_rest_api.this[0].name == "eg-test-thing"
    error_message = "REST API name should equal the tf-label id"
  }

  assert {
    condition     = aws_api_gateway_rest_api.this[0].endpoint_configuration[0].types[0] == "REGIONAL"
    error_message = "endpoint_type input should pass through to endpoint_configuration"
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_api_gateway_rest_api.this) == 0
    error_message = "No REST API should be planned when enabled = false"
  }

  assert {
    condition     = output.id == null
    error_message = "id output should be null when the module is disabled"
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when disabled"
  }
}
