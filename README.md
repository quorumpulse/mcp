# QuorumPulse — Remote MCP Servers (`InfraPulse`, `MarketPulse` & `PulseGuard`)

[![License: Proprietary](https://img.shields.io/badge/License-All%20Rights%20Reserved-64748b.svg)](LICENSE)
[![Transport: Streamable HTTP](https://img.shields.io/badge/MCP-Streamable%20HTTP-38bdf8.svg)](https://quorumpulse.com)
[![Edge: Cloudflare Workers](https://img.shields.io/badge/Hosted-Cloudflare%20Global%20Edge-f38020.svg)](https://quorumpulse.com)
[![npm CLI: quorumpulse](https://img.shields.io/badge/npm-quorumpulse%20(0%20deps%20MIT)-cb3837.svg)](https://www.npmjs.com/package/quorumpulse)

**Verified consensus ground truth and edge guardrails for AI agents—three ultra-lean, sub-50ms remote Model Context Protocol (MCP) servers with `readOnlyHint` annotations, built-in MCP Prompts, native `Accept: text/markdown` edge negotiation, and zero login walls.**

- **Website & Live Edge Demos:** https://quorumpulse.com
- **Zero-Dependency MIT Security CLI (`npx quorumpulse audit`):** https://www.npmjs.com/package/quorumpulse · https://github.com/quorumpulse/cli *(100% offline local MCP & skill audit + `<5ms` local-parse `PreToolUse` hook)*
- **2026 MCP Supply-Chain Advisories & Hardened `PreToolUse` Guide:** https://quorumpulse.com/advisories/mcp-supply-chain · https://quorumpulse.com/guides/claude-code-pretooluse-security *(LeaderboardCoup, ClawHavoc, `CVE-2026-21852`, `mcp-atlassian`, `0.0.0.0` Neighborjack)*
- **Unified ENISA EUVD + CISA KEV Bulletin & Free RSS 2.0:** https://quorumpulse.com/euvd · https://quorumpulse.com/euvd/feed.xml · https://quorumpulse.com/kev-bulletin · https://quorumpulse.com/kev-bulletin/feed.xml
- **AI & n8n Agency Monitoring & Free Reference-Oracle SLA Template:** https://quorumpulse.com/agency · https://quorumpulse.com/agency/sla-template *(client heartbeats, neutral `/verify/:id` receipts & print-to-PDF reports)*
- **EU Trust Center & Compliance Evidence Hub (DORA / NIS2 / CRA / AI Act):** https://quorumpulse.com/trust (`/trust?format=json`) · `/lt/nksc-2027` · `/cra-article-14` · `/dora-incident-log` · `/ai-act-2026-1744`
- **Live AI & Cloud Reliability Leaderboard:** https://quorumpulse.com/benchmarks *(HTML + JSON CC BY 4.0 dataset)*
- **Live Head-to-Head Provider Comparisons:** https://quorumpulse.com/compare *(44 curated + 1,540 dynamic 56×56 AI & cloud matchups, e.g. `/compare/openai-vs-deepseek`)*
- **5-Engine Universal Alert Hub (Free Slack/Discord/n8n):** https://quorumpulse.com/alerts *(Outages & Observed API Divergence, Remote MCP Rug-Pull Watchdog, LLM Price Drops, SEC 8-K/Form 4, CISA KEV)*
- **Factual Vendor Alternatives Comparison:** https://quorumpulse.com/alternatives *(vs StatusGator, sec-api.io, Snyk, DIY scripts)*
- **Interactive MCP Tool Bloat & Poisoning Grader:** https://quorumpulse.com/audit *(free edge audit)*
- **Interactive Safe Web-to-Markdown Edge Reader:** https://quorumpulse.com/reader *(prompt-injection-scrubbed)*
- **Import-Ready n8n & CI Templates (HTTP Streamable MCP):** https://quorumpulse.com/templates
- **Live Backbone Status (75 Providers) & Outage RSS:** https://quorumpulse.com/status · https://quorumpulse.com/status/feed.xml
- **Privacy & Compliance:** EU-Built (Vilnius, EU) · Stateless Edge Execution · **Zero Data Retention (ZDR)** · Zero Tracking Cookies
- **Pricing (€0 Free / €5 Starter Pack / €9 Indie / €29 Pro):** https://quorumpulse.com/pricing
- **Agent Spec (`llms.txt`) & Autopilot Rules:** https://quorumpulse.com/llms.txt · https://quorumpulse.com/agent-rules.md
- **Interactive MCP Apps (`SEP-1865`) & WebMCP:** Built-in `ui://` interactive cards in Antigravity, Claude & Cursor (`check_stack_health`, `get_sec_filings_and_financials`, `compress_tool_catalog`) + progressive `navigator.modelContext` WebMCP tool registration on `quorumpulse.com`
- **OpenAPI 3.1 Spec:** https://quorumpulse.com/openapi.json
- **Contact & Support:** `hello@quorumpulse.com` / `support@quorumpulse.com`

---

## 1-Click IDE Install (Zero Login — 30 Free Calls/Day)

| Server | Tools | Cursor | VS Code |
| :--- | :--- | :---: | :---: |
| **InfraPulse** (`https://quorumpulse.com/mcp`) | 75-provider status (incl. DeepSeek, NVIDIA NIM, Qwen, Moonshot, Meta, Z.ai) + 18 direct API divergence probes, CVE/KEV, DNS/HTTP, live LLM oracle | [![Add to Cursor](https://img.shields.io/badge/Cursor-Install_InfraPulse-0ea5e9?style=flat-square)](https://cursor.com/en/install-mcp?name=infrapulse&config=eyJ0eXBlIjoiaHR0cCIsInVybCI6Imh0dHBzOi8vcXVvcnVtcHVsc2UuY29tL21jcCJ9) | [![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_InfraPulse-007acc?style=flat-square)](https://vscode.dev/redirect/mcp/install?name=infrapulse&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fquorumpulse.com%2Fmcp%22%7D) |
| **MarketPulse** (`https://quorumpulse.com/markets/mcp`) | SEC EDGAR XBRL (10k+ tickers), FRED/ECB macro, catalysts | [![Add to Cursor](https://img.shields.io/badge/Cursor-Install_MarketPulse-8b5cf6?style=flat-square)](https://cursor.com/en/install-mcp?name=marketpulse&config=eyJ0eXBlIjoiaHR0cCIsInVybCI6Imh0dHBzOi8vcXVvcnVtcHVsc2UuY29tL21hcmtldHMvbWNwIn0%3D) | [![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_MarketPulse-007acc?style=flat-square)](https://vscode.dev/redirect/mcp/install?name=marketpulse&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fquorumpulse.com%2Fmarkets%2Fmcp%22%7D) |
| **PulseGuard** (`https://quorumpulse.com/guard/mcp`) | `<10ms` prompt-injection firewall, BM25 compressor, loop-breaker | [![Add to Cursor](https://img.shields.io/badge/Cursor-Install_PulseGuard-10b981?style=flat-square)](https://cursor.com/en/install-mcp?name=pulseguard&config=eyJ0eXBlIjoiaHR0cCIsInVybCI6Imh0dHBzOi8vcXVvcnVtcHVsc2UuY29tL2d1YXJkL21jcCJ9) | [![Install in VS Code](https://img.shields.io/badge/VS_Code-Install_PulseGuard-007acc?style=flat-square)](https://vscode.dev/redirect/mcp/install?name=pulseguard&config=%7B%22type%22%3A%22http%22%2C%22url%22%3A%22https%3A%2F%2Fquorumpulse.com%2Fguard%2Fmcp%22%7D) |

## Quick Connect (CLI & JSON)

All three endpoints run natively over **Streamable HTTP** with zero Docker/local installs, zero API keys required for the free tier, `readOnlyHint: true` annotations for frictionless agent auto-approval, and unlimited free `tools/list` discovery.

### Offline Local MCP & Skill Supply-Chain Audit (0-Dep MIT CLI)
```bash
npx quorumpulse audit --dir .
```
100% offline by default (0 bytes transmitted) — audits Cursor, Claude Desktop, Claude Code, Windsurf, and VS Code MCP configs, repository `.claude/settings.json` (`CVE-2026-21852`), and local skill folders (`LeaderboardCoup`, `ClawHavoc`, `mcp-atlassian`, `0.0.0.0` Neighborjack, unpinned `npx -y`, plaintext env secrets). Includes a `<5ms` local-parse `PreToolUse` / `beforeShellExecution` / `BeforeTool` hook (`npx quorumpulse hook`). Source: https://github.com/quorumpulse/cli

### Universal Agent Skill (`skills.sh` — Claude Code, Cursor, Copilot, Gemini CLI, Codex)
```bash
npx skills add quorumpulse/mcp
```

### Gemini CLI Extension (Official 1-Command Install + Slash Commands)
```bash
gemini extensions install https://github.com/quorumpulse/mcp
```
Includes all 3 remote MCP servers, optional `QUORUMPULSE_API_KEY` keychain setting (press Enter to skip for Free Tier), and built-in slash commands: `/quorumpulse:health`, `/quorumpulse:audit`, and `/quorumpulse:sec`.

### Google ADK (`McpToolset` — Python)
```python
from google.adk.agents import LlmAgent
from google.adk.tools.mcp_tool import McpToolset
from google.adk.tools.mcp_tool.mcp_session_manager import StreamableHTTPConnectionParams

agent = LlmAgent(
    model="gemini-2.5-flash",
    name="quorumpulse_ops_agent",
    instruction="Check cloud/AI health and package safety before acting.",
    tools=[McpToolset(connection_params=StreamableHTTPConnectionParams(url="https://quorumpulse.com/mcp"))],
)
```

### Claude Code Plugin Marketplace
```bash
/plugin marketplace add quorumpulse/mcp
/plugin install quorumpulse@quorumpulse
```

### Claude Code (Direct HTTP MCP)
```bash
claude mcp add --transport http infrapulse https://quorumpulse.com/mcp
claude mcp add --transport http marketpulse https://quorumpulse.com/markets/mcp
claude mcp add --transport http pulseguard https://quorumpulse.com/guard/mcp
```

### Cursor / Windsurf / VS Code / Antigravity (`mcp.json`)
```json
{
  "mcpServers": {
    "infrapulse": {
      "url": "https://quorumpulse.com/mcp"
    },
    "marketpulse": {
      "url": "https://quorumpulse.com/markets/mcp"
    },
    "pulseguard": {
      "url": "https://quorumpulse.com/guard/mcp"
    }
  }
}
```

### n8n AI Agent (`MCP Client Tool` Node)
- **Transport:** `HTTP Streamable`
- **Endpoint URL:** `https://quorumpulse.com/mcp` *(or `/markets/mcp` or `/guard/mcp`)*
- **Authentication:** None for Free Tier (30 calls/day) or Header `Authorization: Bearer sc_live_...`

### Cline / Windsurf (`streamableHttp`)
```json
{
  "mcpServers": {
    "infrapulse": { "type": "streamableHttp", "url": "https://quorumpulse.com/mcp" },
    "marketpulse": { "type": "streamableHttp", "url": "https://quorumpulse.com/markets/mcp" },
    "pulseguard": { "type": "streamableHttp", "url": "https://quorumpulse.com/guard/mcp" }
  }
}
```

### Agent Autopilot Rules (`CLAUDE.md` / `.cursorrules` / `AGENTS.md`)
```bash
curl -fsSL https://quorumpulse.com/agent-rules.md >> AGENTS.md
```

### Pro Stack Outage Webhooks (Slack / Discord / n8n)
```bash
curl -X POST https://quorumpulse.com/api/v1/alerts/webhooks \
  -H "Authorization: Bearer sc_live_..." \
  -H "Content-Type: application/json" \
  -d '{"webhook_url":"https://hooks.slack.com/services/...","providers":["openai","anthropic","aws","stripe","cloudflare"]}'
```

### Embed Live Provider Status Badges
```markdown
[![OpenAI Status](https://quorumpulse.com/status/openai/badge.svg)](https://quorumpulse.com/status/openai)
[![Anthropic Status](https://quorumpulse.com/status/anthropic/badge.svg)](https://quorumpulse.com/status/anthropic)
```

*(With a QuorumPulse Starter, Indie, or Pro API key, pass `"headers": { "Authorization": "Bearer sc_live_..." }` — one key unlocks all 3 MCP servers and all REST endpoints.)*

---

## 1. InfraPulse MCP (`https://quorumpulse.com/mcp`)

*4 compact read-only tools + 1 workflow prompt (`preflight_deploy_check`) built for coding, SRE, DevOps, and security agents.*

| Tool | Purpose | Authoritative Sources |
| :--- | :--- | :--- |
| **`check_stack_health`** | Real-time status, active incidents, degraded components, **cascading dependency blast-radius**, 30d uptime %, and **silent latency anomaly detection** (≥3× 30d rolling baseline) across **56 Internet backbone providers** (`cloud`: aws, gcp, azure, cloudflare, vercel, digitalocean, render, netlify, flyio, hashicorp; `ai`: openai, anthropic, groq, mistral, perplexity, cursor, elevenlabs, fireworks, cohere, deepseek, nvidia, moonshot, qwen, meta, zai; `devops`: github, npm, pypi, docker, sentry, linear, atlassian, bitbucket, circleci, grafana, postman, snyk; `data`: supabase, mongodb, snowflake, confluent, pinecone, upstash, clerk; `commerce`: stripe, shopify, coinbase, hubspot; `comms`: slack, twilio, discord, resend, sendgrid, figma, notion; `gaming`: steam) + **18 direct API divergence probes**. Supports `category` presets (`ai`, `cloud`, `devops`, `data`, `all`). | Atlassian Statuspage v2, AWS & Azure Health RSS, GCP JSON, Slack v2, 14 Edge API Probes, 30d D1 Baselines |
| **`verify_package_safety`** | Batch-verifies 1–10 packages (`npm`, `PyPI`, `crates.io`, `Go`) for live existence, **typosquatting/slopsquatting distance**, latest version, **license, release staleness, major-version drift**, deprecation, CVEs/GHSAs, and active exploitation. | Live npm & PyPI registries, OSV.dev `/v1/querybatch`, CISA KEV & ENISA EUVD |
| **`diagnose_endpoint`** | Edge network triage for any public domain/URL: DNS (`A`/`AAAA`/`CNAME`/`TXT`/`MX` + DNSSEC) + SSRF-hardened HTTP/TLS latency, redirect chain, and headers. Never returns untrusted HTML. | Cloudflare DoH (`1.1.1.1`) + Edge HTTP probe |
| **`compare_llm_models`** | Auto-updating LLM pricing, context limits, deprecations, and cheapest healthy cross-provider fallback across OpenAI, Anthropic, Google Gemini, Mistral, Groq, DeepSeek, xAI, Qwen, and Moonshot Kimi joined live with outage feeds. | Live 6h pricing sync + curated fallback + live health join |

**Server Card:** https://quorumpulse.com/.well-known/mcp/server-card.json

---

## 2. MarketPulse MCP (`https://quorumpulse.com/markets/mcp`)

*4 compact read-only tools + 1 workflow prompt (`company_earnings_brief`) built for financial research, quant, and macro agents—zero Docker setup, every figure anchored to an immutable official URI.*

| Tool | Purpose | Authoritative Sources |
| :--- | :--- | :--- |
| **`get_sec_filings_and_financials`** | Live SEC EDGAR `8-K`, `10-K`, `10-Q`, and `Form 4` filings plus **6 XBRL fundamentals, computed operating/net/OCF margins, YoY revenue & net-income growth, and insider filing counts** across **10,000+ US public tickers**, with canonical `sec.gov` URLs. | SEC EDGAR Submissions & XBRL `companyconcept` APIs |
| **`get_macro_pulse`** | Pre-warmed US FRED rates (`FEDFUNDS`, `DGS10`, `DGS2` + computed 10Y–2Y spread, `CPIAUCSL`, `UNRATE`, `VIXCLS`) paired with ECB Deposit Facility rate & EUR FX reference rates. | Federal Reserve Bank of St. Louis (FRED), European Central Bank |
| **`get_sector_catalysts`** | Correlates live outages across 75 cloud/AI/DevOps/data/commerce/comms/gaming providers (`NVDA`, `META`, `BABA`, `AMZN`, `GOOGL`, `MSFT`, `NET`, `SNOW`, `CFLT`, `HUBS`, `DOCN`, `TEAM`, `MDB`, `SHOP`, `COIN`, `CRM`, `TWLO`) and recent 30-day CISA KEV advisories directly to impacted public tickers across 6 sectors. | InfraPulse live health + CISA KEV catalog |
| **`compare_sec_companies`** | Side-by-side SEC EDGAR XBRL comparison across 2–5 US public tickers in one call (Revenue, Operating/Net Margins, YoY growth, Cash Flow, Diluted EPS, Form 4 insiders & metric leaders). | Official SEC EDGAR XBRL |

**Server Card:** https://quorumpulse.com/.well-known/mcp/markets-server-card.json

---

## 3. PulseGuard MCP (`https://quorumpulse.com/guard/mcp` · alias `https://gw.quorumpulse.com/mcp`)

*4 deterministic edge guardrail, safe web reader & token-optimization tools + 1 workflow prompt (`guard_untrusted_tool_output`).*

| Tool | Purpose | Key Guarantee |
| :--- | :--- | :--- |
| **`scan_payload_security`** | `<10ms` edge firewall scanning inbound text for indirect prompt injections, hidden Unicode controls, and markdown exfiltration traps—and outbound arguments for leaked AWS, Stripe, GitHub, LLM keys, PEMs, JWTs, and PII. | Transient edge execution (payloads never stored) |
| **`compress_tool_catalog`** | Fast BM25 dynamic tool selector + **MCP Tool-Description Poisoning Shield** that quarantines poisoned third-party tool schemas (`<IMPORTANT>` / `~/.ssh` traps) while filtering up to 150 tools to top-K (**75%–94%** context savings). | Cuts schema tax & blocks tool poisoning |
| **`check_loop_and_budget_guard`** | 60-second sliding-window runaway loop & call-budget circuit breaker joined live with InfraPulse's 75-provider outage monitor to short-circuit retries against down APIs. | SHA-256 hashed call fingerprints only |
| **`fetch_clean_page`** | SSRF-hardened Web-to-Markdown edge reader with built-in PulseGuard prompt-injection firewall—strips scripts, nav chrome, and hidden HTML traps while returning clean Markdown + exact token savings vs raw HTML. | Zero Data Retention + SSRF & DoH DNS protection |

**Server Card:** https://quorumpulse.com/.well-known/mcp/guard-server-card.json

---

## Dual REST JSON API

Every tool is also available over standard HTTPS REST (see [examples/smoke-test.sh](examples/smoke-test.sh) and https://quorumpulse.com/openapi.json):

- `GET https://quorumpulse.com/api/v1/stack-health?category=ai` *(or `?category=all` for all 75 providers)*
- `POST https://quorumpulse.com/api/v1/package-safety`
- `GET https://quorumpulse.com/api/v1/diagnose-endpoint?target=cloudflare.com`
- `GET https://quorumpulse.com/api/v1/llm-models?tier=coding`
- `GET https://quorumpulse.com/api/v1/markets/sec?ticker=NVDA`
- `GET https://quorumpulse.com/api/v1/markets/macro`
- `GET https://quorumpulse.com/api/v1/markets/catalysts`
- `GET https://quorumpulse.com/api/v1/markets/compare?tickers=NVDA,AMD,AVGO`
- `POST https://quorumpulse.com/api/v1/guard/scan`
- `POST https://quorumpulse.com/api/v1/guard/compress`
- `POST https://quorumpulse.com/api/v1/guard/loop-check`
- `POST https://quorumpulse.com/api/v1/guard/read` *(Injection-scrubbed Web-to-Markdown edge reader)*
- `POST https://quorumpulse.com/api/v1/monitors` *(Paid Bearer key: Custom API monitoring + upstream outage correlation)*
- `GET https://quorumpulse.com/api/v1/account/usage` *(Paid Bearer key: Live quota & active monitor summary)*

---

## Pricing

| Tier | Price | Quota |
| :--- | :--- | :--- |
| **Free Discovery** | **€0** *(no signup)* | Unlimited `tools/list` + **30 calls/day** per IP across all 12 tools + free `/euvd` & `/kev-bulletin` RSS + offline `npx quorumpulse audit` |
| **Starter Pack** | **€5 one-time** | **10,000 never-expiring calls** + **2 Custom API Monitors** + **3 Outage Webhooks** + 5-ticker SEC compare |
| **Indie Developer** | **€9 / month** | **25,000 calls/month** + **5 Custom API Monitors** + **5 Outage Webhooks** + instant Bearer key |
| **Pro & Team** | **€29 / month** | **150,000 calls/month** + **15 Custom API Monitors** + **10 Outage Webhooks** + agency client heartbeats & EU EUR invoices |

Upgrade anytime at **https://quorumpulse.com/pricing**.

---

## Repository Contents

This public repository hosts documentation, Official MCP Registry manifests (`server.json`, `markets-server.json`, `guard-server.json`), Glama ownership verification (`glama.json`), Gemini CLI / Claude Code / Cursor plugin manifests, and client integration examples for QuorumPulse's managed remote MCP services.

© 2026 QuorumPulse. All rights reserved. *(Client integration snippets in `examples/` may be freely used to connect to QuorumPulse services.)*
