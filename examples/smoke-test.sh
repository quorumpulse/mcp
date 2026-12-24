#!/usr/bin/env bash
set -euo pipefail

echo "=== 1. InfraPulse MCP: tools/list ==="
curl -sS -X POST https://signalcraftlabs.dev/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' | head -c 400
echo -e "\n"

echo "=== 2. MarketPulse MCP: tools/list ==="
curl -sS -X POST https://signalcraftlabs.dev/markets/mcp \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":2,"method":"tools/list","params":{}}' | head -c 400
echo -e "\n"

echo "=== 3. REST: Live Stack Health ==="
curl -sS "https://signalcraftlabs.dev/api/v1/stack-health?providers=cloudflare,openai,anthropic,aws,gcp" | head -c 400
echo -e "\n"

echo "=== 4. REST: Live SEC EDGAR NVDA ==="
curl -sS "https://signalcraftlabs.dev/api/v1/markets/sec?ticker=NVDA&limit=2" | head -c 400
echo -e "\n"
