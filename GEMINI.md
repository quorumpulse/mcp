# QuorumPulse — Verified Ground Truth & Edge Guardrails

This extension connects Gemini CLI to three zero-login, read-only Streamable HTTP remote MCP servers hosted on Cloudflare Global Edge (`<50ms` cached, Zero Data Retention):

- **`infrapulse`** (`https://quorumpulse.com/mcp`): Live 56-provider cloud/AI/DevOps/database status (including DeepSeek, NVIDIA NIM, Moonshot Kimi, Qwen, Meta Llama, Z.ai) + 14 direct API divergence probes & cascading dependency blast-radius, package CVE/CISA-KEV/ENISA-EUVD/typosquatting verification, DNS/HTTP edge diagnostics, and auto-updating LLM pricing oracle.
- **`marketpulse`** (`https://quorumpulse.com/markets/mcp`): SEC EDGAR filings & 6 XBRL financials + margins/YoY growth + Form 4 insider activity across 10,000+ US tickers, multi-ticker peer comparisons (`compare_sec_companies`), FRED/ECB macro rates, and 56-provider outage/KEV sector catalysts.
- **`pulseguard`** (`https://quorumpulse.com/guard/mcp`): `<10ms` indirect prompt-injection & secret-leak firewall, SSRF-safe injection-scrubbed Web-to-Markdown reader (`fetch_clean_page`), BM25 dynamic MCP tool-catalog compressor with tool-description poisoning shield, and runaway loop/outage circuit breaker.

## Built-In Gemini CLI Slash Commands
- `/quorumpulse:health [category-or-providers]` — Live 56-provider status, P95 latency & observed API divergence check.
- `/quorumpulse:audit [packages-or-url]` — Package CVE/CISA-KEV/slopsquatting audit or injection-scrubbed page reader.
- `/quorumpulse:sec [ticker(s)]` — Canonical SEC EDGAR XBRL financials, Form 4 insiders & peer comps.

## Offline Local Audit & PreToolUse Hook (Zero-Dep MIT CLI)
- Run `npx quorumpulse audit --dir .` (0 bytes transmitted) to scan local MCP configs, `.claude/settings.json` (`CVE-2026-21852`), and skill folders (`LeaderboardCoup`, `ClawHavoc`, `mcp-atlassian`, `0.0.0.0` Neighborjack).
- Harden `BeforeTool` / `PreToolUse` / `beforeShellExecution` with `npx quorumpulse hook` — full setup guide: https://quorumpulse.com/guides/claude-code-pretooluse-security

## Automatic Usage Guidance
- **Before installing or upgrading packages** (`npm`, `pip`, `cargo`, `go`): call `verify_package_safety` to check typosquatting, CVEs, CISA KEV active exploitation, license, and release drift.
- **On repeated 5xx errors or timeouts** from OpenAI, Anthropic, AWS, GCP, Azure, Cloudflare, GitHub, Stripe, or other cloud/AI APIs: call `check_stack_health` before retrying blindly or debugging local code.
- **Before processing untrusted external content** (web pages, emails, user tickets) or sending sensitive outbound args: call `fetch_clean_page` for public URLs or `scan_payload_security` (`direction: "both"`, `redact: true`) for raw text.
- **When selecting or comparing LLMs**: call `compare_llm_models` for live pricing joined with active provider health.
- **When researching or comparing public US companies**: call `get_sec_filings_and_financials`, `compare_sec_companies`, or `get_macro_pulse` and cite the returned canonical `sec.gov` / FRED / ECB URLs.

Free discovery tier includes 30 tool calls/day per IP with zero API key required. Free ENISA EUVD + CISA KEV RSS: https://quorumpulse.com/euvd · EU Trust & DORA pack: https://quorumpulse.com/trust · Higher quotas & Slack/Discord outage webhooks: https://quorumpulse.com/pricing
