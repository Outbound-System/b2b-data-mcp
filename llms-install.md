# Installing Outbound System Unlimited B2B Data MCP Server

This is a **hosted remote MCP server** using **Streamable HTTP** transport and **OAuth 2.1 (PKCE + Dynamic Client Registration)**. No local build, Python runtime, or Docker container is required.

## Endpoint Details

- **Server Name:** `outbound-system`
- **Transport:** `streamable-http` (`http`)
- **Remote URL:** `https://api.data.outboundsystem.com/mcp`
- **Authentication:** OAuth 2.1 (browser login opens automatically on first connection) or `Authorization: Bearer <OUTBOUND_API_KEY>`
- **Free Trial (5,000 enriched leads, no card required):** https://data.outboundsystem.com/signup

## Cline / Cursor / Windsurf Configuration (`mcp.json`)

Add the following entry to your MCP settings file:

```json
{
  "mcpServers": {
    "outbound-system": {
      "url": "https://api.data.outboundsystem.com/mcp"
    }
  }
}
```

If your client requires explicit Streamable HTTP transport typing:

```json
{
  "mcpServers": {
    "outbound-system": {
      "type": "streamableHttp",
      "url": "https://api.data.outboundsystem.com/mcp"
    }
  }
}
```

## Optional: API Key Header Authentication (Non-OAuth Clients)

If a client does not support OAuth 2.1 browser authorization yet, create an API key in https://data.outboundsystem.com (API tab) and configure:

```json
{
  "mcpServers": {
    "outbound-system": {
      "url": "https://api.data.outboundsystem.com/mcp",
      "headers": {
        "Authorization": "Bearer osd_live_YOUR_API_KEY"
      }
    }
  }
}
```

## Verification Step

Once connected, call `estimate_audience` (free, consumes 0 leads) with a simple test query such as:
- `job_title_keywords: ["VP Sales"]`
- `countries: ["United States"]`
- `min_employees: 50`

If a total count and breakdown return, setup is complete.

## Bulk Exports (10,000+ Leads Without LLM Token Burn)

For large CSV/JSON exports, install or run the companion CLI instead of streaming thousands of rows through the LLM context window:

```bash
npx @outboundsystem/cli login
npx @outboundsystem/cli search people --title "VP Sales" --country "United States" --verified --has-cell --out leads.csv
```
