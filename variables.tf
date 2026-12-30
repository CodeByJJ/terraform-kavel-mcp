variable "server_name" {
  description = "MCP server key emitted inside mcpServers configuration blocks."
  type        = string
  default     = "kavel"
}

variable "base_url" {
  description = "Base origin for the Kavel public OpenAPI 3.1 and Streamable HTTP MCP endpoints."
  type        = string
  default     = "https://www.kavel.ai"

  validation {
    condition     = startswith(var.base_url, "https://")
    error_message = "base_url must start with https://."
  }
}

variable "mcp_path" {
  description = "Relative path to the Streamable HTTP MCP endpoint."
  type        = string
  default     = "/api/mcp"
}

variable "openapi_path" {
  description = "Relative path to the OpenAPI 3.1.0 specification document."
  type        = string
  default     = "/api/v1/openapi.json"
}

variable "api_key_env_var" {
  description = "Environment variable placeholder referenced by MCP clients for Bearer authentication."
  type        = string
  default     = "KAVEL_API_KEY"
}

variable "default_media_type" {
  description = "Default workflow media track exposed in structured client metadata (video, image, music, or gif)."
  type        = string
  default     = "video"

  validation {
    condition     = contains(["video", "image", "music", "gif"], var.default_media_type)
    error_message = "default_media_type must be one of: video, image, music, gif."
  }
}

variable "timeout_seconds" {
  description = "Client request timeout in seconds for MCP tool invocations."
  type        = number
  default     = 120

  validation {
    condition     = var.timeout_seconds >= 10 && var.timeout_seconds <= 600
    error_message = "timeout_seconds must be between 10 and 600."
  }
}
