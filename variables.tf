variable "protocol_type" {
  description = "The API protocol. HTTP or WEBSOCKET."
  type        = string
  default     = "HTTP"

  validation {
    condition     = contains(["HTTP", "WEBSOCKET"], var.protocol_type)
    error_message = "protocol_type must be either HTTP or WEBSOCKET."
  }
}

variable "description" {
  description = "Description of the API."
  type        = string
  default     = null
}

variable "cors_configuration" {
  description = "CORS configuration for the HTTP API. Set to null to disable managed CORS."
  type = object({
    allow_origins     = optional(list(string))
    allow_methods     = optional(list(string))
    allow_headers     = optional(list(string))
    expose_headers    = optional(list(string))
    allow_credentials = optional(bool)
    max_age           = optional(number)
  })
  default = null
}
