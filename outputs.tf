output "mcp_endpoint" {
  description = "Resolved Streamable HTTP MCP endpoint URL."
  value       = local.mcp_endpoint
}

output "openapi_url" {
  description = "Resolved OpenAPI 3.1.0 specification URL."
  value       = local.openapi_url
}

output "llms_txt_url" {
  description = "Resolved llms.txt discovery index URL."
  value       = local.llms_txt_url
}

output "client_config" {
  description = "Structured mcpServers configuration map for IDE and agent clients."
  value       = local.client_config
}

output "client_config_json" {
  description = "Ready-to-write JSON configuration for Claude Desktop, Cursor, Windsurf, and VS Code MCP clients."
  value       = jsonencode(local.client_config)
}

output "studio_endpoints" {
  description = "Canonical Kavel web studio, free browser utility, and machine-readable API endpoint map."
  value       = local.studio_endpoints
}
