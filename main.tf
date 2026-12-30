locals {
  trimmed_base_url = trimsuffix(var.base_url, "/")
  mcp_endpoint     = "${local.trimmed_base_url}${var.mcp_path}"
  openapi_url      = "${local.trimmed_base_url}${var.openapi_path}"
  llms_txt_url     = "${local.trimmed_base_url}/llms.txt"

  mcp_server_entry = {
    type = "http"
    url  = local.mcp_endpoint
    headers = {
      Authorization = "Bearer $${${var.api_key_env_var}}"
    }
    timeoutSeconds = var.timeout_seconds
  }

  client_config = {
    mcpServers = {
      (var.server_name) = local.mcp_server_entry
    }
  }

  studio_endpoints = {
    homepage              = "${local.trimmed_base_url}/"
    pricing               = "${local.trimmed_base_url}/pricing"
    transparent_gif_maker = "${local.trimmed_base_url}/free/transparent-gif-maker"
    openapi               = local.openapi_url
    mcp                   = local.mcp_endpoint
    llms_txt              = local.llms_txt_url
  }
}
