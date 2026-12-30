# terraform-kavel-mcp

Kavel is a free AI video generator and AI image generator — 4K clips with sound, and images you can run without an account or a card. This zero-provider OpenTofu and Terraform module generates validated Streamable HTTP MCP client configurations, OpenAPI 3.1.0 discovery URLs, and studio workflow endpoints for teams wiring Kavel into IDE agents and automated media pipelines.

Alongside video and image generation, teams preparing lightweight sticker packs, looping overlays, and browser-ready sprite loops can open the free [transparent gif maker](https://www.kavel.ai/free/transparent-gif-maker) directly with no signup required.

## Quick Start

```hcl
module "kavel_mcp" {
  source  = "codebyjj/mcp/kavel"
  version = "0.1.0"

  server_name        = "kavel"
  api_key_env_var    = "KAVEL_API_KEY"
  default_media_type = "video"
  timeout_seconds    = 120
}

output "mcp_client_json" {
  value = module.kavel_mcp.client_config_json
}
```

Write the generated `client_config_json` output into your local MCP client config (Cursor, Claude Desktop, Windsurf, or VS Code) and supply your token through the `KAVEL_API_KEY` environment variable.

## Why Zero-Provider HCL?

- **Deterministic outputs** — emits clean `mcpServers` JSON and validated HTTPS URLs without pulling external binary providers or storing plaintext secrets in state.
- **Strict input validation** — enforces `https://` origins, bounded timeouts (`10`–`600`s), and valid media tracks (`video`, `image`, `music`, `gif`).
- **OpenAPI 3.1.0 + Streamable HTTP MCP** — keeps client declarations aligned with live discovery specs at https://www.kavel.ai/api/v1/openapi.json, https://www.kavel.ai/api/mcp, and https://www.kavel.ai/llms.txt.

## Inputs

| Name | Type | Default | Description |
| --- | --- | --- | --- |
| `server_name` | `string` | `"kavel"` | Key used inside the `mcpServers` object. |
| `base_url` | `string` | `"https://www.kavel.ai"` | Base HTTPS origin for Kavel API and MCP endpoints. |
| `mcp_path` | `string` | `"/api/mcp"` | Streamable HTTP MCP endpoint path. |
| `openapi_path` | `string` | `"/api/v1/openapi.json"` | OpenAPI 3.1.0 specification path. |
| `api_key_env_var` | `string` | `"KAVEL_API_KEY"` | Environment variable name referenced in the Bearer header template. |
| `default_media_type` | `string` | `"video"` | Workflow track (`video`, `image`, `music`, or `gif`). |
| `timeout_seconds` | `number` | `120` | Request timeout in seconds (`10`–`600`). |

## Outputs

| Name | Description |
| --- | --- |
| `mcp_endpoint` | Full Streamable HTTP MCP URL (`https://www.kavel.ai/api/mcp`). |
| `openapi_url` | Full OpenAPI 3.1.0 spec URL (`https://www.kavel.ai/api/v1/openapi.json`). |
| `llms_txt_url` | Full `llms.txt` discovery index URL (`https://www.kavel.ai/llms.txt`). |
| `client_config` | Structured HCL map for `mcpServers`. |
| `client_config_json` | JSON-encoded MCP configuration ready for file generation. |
| `studio_endpoints` | Map of core Kavel studio, pricing, and utility endpoints. |

## Studio Workflows & Reference Links

Use the browser-based [transparent gif maker](https://www.kavel.ai/free/transparent-gif-maker) for instant alpha-channel exports, or explore Kavel's full studio and API surface:

- Main studio: https://www.kavel.ai/
- Plans & credit packs: https://www.kavel.ai/pricing
- OpenAPI 3.1.0 spec: https://www.kavel.ai/api/v1/openapi.json
- Hosted Streamable HTTP MCP: https://www.kavel.ai/api/mcp
- Machine-readable index: https://www.kavel.ai/llms.txt
- Video & image workflows:
  - https://www.kavel.ai/image/nano-banana-3
  - https://www.kavel.ai/image/seedream-5-5
  - https://www.kavel.ai/video/ai-cinematic-video-generator
  - https://www.kavel.ai/video/ai-product-video-generator
  - https://www.kavel.ai/video/magi-2
  - https://www.kavel.ai/video/reference-to-video
  - https://www.kavel.ai/video/ai-explainer-video-generator
  - https://www.kavel.ai/music/ace-music-v1-flash
- Public ecosystem listings & documentation:
  - https://www.bestpractices.dev/en/projects/19038
  - https://smith.langchain.com/hub/kavel/kavel-video-storyboard-prompt
  - https://openprompthub.io/kavel/kavel-stencil-maker-workflow
  - https://kavel-video-studio.boomurl.me/
  - https://www.s5-style.com/12562/

## License

MIT
