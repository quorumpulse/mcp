# SignalCraft Labs — Remote MCP Servers (`InfraPulse` & `MarketPulse`)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Transport: Streamable HTTP](https://img.shields.io/badge/MCP-Streamable%20HTTP-38bdf8.svg)](https://signalcraftlabs.dev)
[![Edge: Cloudflare Workers](https://img.shields.io/badge/Hosted-Cloudflare%20Global%20Edge-f38020.svg)](https://signalcraftlabs.dev)

**Deterministic, sub-50ms remote Model Context Protocol (MCP) servers engineered for AI coding, DevOps, security, and financial research agents—with minimal context tax and zero login walls.**

- **Website & Live Docs:** https://signalcraftlabs.dev
- **Pricing (€0 Free Discovery / €29 Pro):** https://signalcraftlabs.dev/pricing
- **Agent Spec (`llms.txt`):** https://signalcraftlabs.dev/llms.txt
- **OpenAPI 3.1 Spec:** https://signalcraftlabs.dev/openapi.json
- **Contact:** `hello@signalcraftlabs.dev`

---

## Quick Connect (Zero Signup — 100 Free Calls/Day)

Both endpoints run natively over **Streamable HTTP** with zero local installs, zero API keys required for the free tier, and unlimited free `tools/list` discovery.

### Claude Code
```bash
claude mcp add --transport http infrapulse https://signalcraftlabs.dev/mcp
claude mcp add --transport http marketpulse https://signalcraftlabs.dev/markets/mcp
```

### Cursor / Windsurf / VS Code / Antigravity (`mcp.json`)
```json
{
  "mcpServers": {
    "infrapulse": {
      "url": "https://signalcraftlabs.dev/mcp"
    },
    "marketpulse": {
      "url": "https://signalcraftlabs.dev/markets/mcp"
    }
  }
}
```

*(With a SignalCraft Labs Pro API key, pass `"headers": { "Authorization": "Bearer sc_live_..." }` — one key unlocks both MCP servers and all REST endpoints for 100,000 calls/month.)*

---

## 1. InfraPulse MCP (`https://signalcraftlabs.dev/mcp`)

*4 compact tools (<1,500 tokens total schema footprint) built for coding, SRE, DevOps, and security agents.*

| Tool | Purpose | Authoritative Sources |
| :--- | :--- | :--- |
| **`check_stack_health`** | Real-time status, active incidents, degraded components, blast radius, and 30d uptime % across **24 Internet backbone providers** (`cloud`: aws, gcp, azure, cloudflare, vercel; `ai`: openai, anthropic, groq, mistral, perplexity; `devops`: github, npm, pypi, docker, sentry; `data`: supabase, mongodb; `commerce`: stripe, shopify, coinbase; `comms`: slack, twilio, discord; `gaming`: steam). Supports `category` presets (`ai`, `cloud`, `devops`, `all`). | Atlassian Statuspage v2, AWS & Azure Health RSS, GCP JSON, Slack v2, Edge Probes |
| **`verify_package_safety`** | Batch-verifies 1–10 packages (`npm`, `PyPI`, `crates.io`, `Go`) for live existence, latest version, deprecation, CVEs/GHSAs, and active exploitation. | Live npm & PyPI registries, OSV.dev `/v1/querybatch`, CISA KEV |
| **`diagnose_endpoint`** | Edge network triage for any public domain/URL: DNS (`A`/`AAAA`/`CNAME`/`TXT`/`MX` + DNSSEC) + SSRF-hardened HTTP/TLS latency, redirect chain, and headers. Never returns untrusted HTML. | Cloudflare DoH (`1.1.1.1`) + Edge HTTP probe |
| **`compare_llm_models`** | Read-only pricing, context limits, deprecations, and cheapest healthy cross-provider fallback across OpenAI, Anthropic, Google Gemini, Mistral, Groq, and DeepSeek joined live with outage feeds. | Curated versioned catalog + live health join |

**Server Card:** https://signalcraftlabs.dev/.well-known/mcp/server-card.json

---

## 2. MarketPulse MCP (`https://signalcraftlabs.dev/markets/mcp`)

*3 compact tools built for financial research, quant, and macro agents—every figure anchored to an immutable official URI.*

| Tool | Purpose | Authoritative Sources |
| :--- | :--- | :--- |
| **`get_sec_filings_and_financials`** | Live SEC EDGAR `8-K`, `10-K`, `10-Q`, and `Form 4` filings plus XBRL Revenue, Net Income & Diluted EPS across **10,000+ US public tickers**, with canonical `sec.gov` URLs. | SEC EDGAR Submissions & XBRL `companyconcept` APIs |
| **`get_macro_pulse`** | Live US FRED rates (`FEDFUNDS`, `DGS10`, `DGS2` + computed 10Y–2Y spread, `CPIAUCSL`, `UNRATE`, `VIXCLS`) paired with ECB Deposit Facility rate & EUR FX reference rates. | Federal Reserve Bank of St. Louis (FRED), European Central Bank |
| **`get_sector_catalysts`** | Correlates live outages across 24 cloud/AI/data/commerce/comms/gaming providers (`AMZN`, `GOOGL`, `MSFT`, `NET`, `MDB`, `SHOP`, `COIN`, `CRM`, `TWLO`) and recent 30-day CISA KEV advisories directly to impacted public tickers across 6 sectors. | InfraPulse live health + CISA KEV catalog |

**Server Card:** https://signalcraftlabs.dev/.well-known/mcp/markets-server-card.json

---

## Dual REST JSON API

Every tool is also available over standard HTTPS REST (see [examples/smoke-test.sh](examples/smoke-test.sh) and https://signalcraftlabs.dev/openapi.json):

- `GET https://signalcraftlabs.dev/api/v1/stack-health?category=ai` *(or `?category=all` for all 24 providers)*
- `POST https://signalcraftlabs.dev/api/v1/package-safety`
- `GET https://signalcraftlabs.dev/api/v1/diagnose-endpoint?target=cloudflare.com`
- `GET https://signalcraftlabs.dev/api/v1/llm-models?tier=coding`
- `GET https://signalcraftlabs.dev/api/v1/markets/sec?ticker=NVDA`
- `GET https://signalcraftlabs.dev/api/v1/markets/macro`
- `GET https://signalcraftlabs.dev/api/v1/markets/catalysts`

---

## Pricing

| Tier | Price | Quota |
| :--- | :--- | :--- |
| **Free Discovery** | **€0** *(no signup)* | Unlimited `tools/list` + **100 calls/day** per IP |
| **Pro Developer / Team** | **€29 / month** | **100,000 calls/month** across all SignalCraft MCP endpoints + instant Bearer API key |
| **Scale Overage** | **€0.002 / call** | Async metered overage with hard spend caps & idempotency protection |

Upgrade anytime at **https://signalcraftlabs.dev/pricing**.

---

## Repository Contents

This public repository hosts documentation, Official MCP Registry manifests (`server.json`, `markets-server.json`), Glama ownership verification (`glama.json`), and client integration examples for SignalCraft Labs' managed remote MCP services.

MIT License © 2026 SignalCraft Labs
