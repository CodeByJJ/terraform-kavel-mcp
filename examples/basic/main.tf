module "kavel_mcp" {
  source = "../.."

  server_name        = "kavel"
  api_key_env_var    = "KAVEL_API_KEY"
  default_media_type = "video"
  timeout_seconds    = 120
}

output "mcp_client_json" {
  value = module.kavel_mcp.client_config_json
}

output "endpoints" {
  value = module.kavel_mcp.studio_endpoints
}
