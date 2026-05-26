variable "description" {
  description = "Description of the REST API"
  type        = string
  default     = null
}

variable "endpoint_type" {
  description = "Endpoint type (REGIONAL, EDGE, PRIVATE)"
  type        = string
  default     = "REGIONAL"
  validation {
    condition     = contains(["REGIONAL", "EDGE", "PRIVATE"], var.endpoint_type)
    error_message = "endpoint_type must be REGIONAL, EDGE, or PRIVATE."
  }
}
