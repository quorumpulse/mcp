# Installing QuorumPulse MCP Servers in Cline

QuorumPulse provides **hosted remote Streamable HTTP MCP servers** — **do not clone this repository or run any local build/install command.**

Configure one or all three remote endpoints directly in Cline's MCP settings (`cline_mcp_settings.json`) using `"type": "streamableHttp"`:

```json
{
  "mcpServers": {
    "infrapulse": {
      "type": "streamableHttp",
      "url": "https://quorumpulse.com/mcp",
      "disabled": false
    },
    "marketpulse": {
      "type": "streamableHttp",
      "url": "https://quorumpulse.com/markets/mcp",
      "disabled": false
    },
    "pulseguard": {
      "type": "streamableHttp",
      "url": "https://quorumpulse.com/guard/mcp",
      "disabled": false
    }
  }
}
```

## Authentication (Optional)
- **Free Discovery Tier:** Works immediately with zero API key (30 tool calls/day per IP, unlimited `tools/list`).
- **Paid Plans (Starter €5 one-time / Indie €9/mo / Pro €29/mo):** If the user provides a QuorumPulse API key (`sc_live_...`), add:
  ```json
  "headers": {
    "Authorization": "Bearer sc_live_..."
  }
  ```

## Verification
After adding the config, verify connectivity by listing tools on `infrapulse` (4 tools: `check_stack_health`, `verify_package_safety`, `diagnose_endpoint`, `compare_llm_models`), `marketpulse` (4 tools: `get_sec_filings_and_financials`, `get_macro_pulse`, `get_sector_catalysts`, `compare_sec_companies`), and `pulseguard` (4 tools: `scan_payload_security`, `compress_tool_catalog`, `check_loop_and_budget_guard`, `fetch_clean_page`).
