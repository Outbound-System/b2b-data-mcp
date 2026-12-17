<p align="center">
  <img src="./assets/logo-400.png" alt="Outbound System" width="84" height="84" />
</p>

<h1 align="center">Outbound System — Unlimited B2B Data MCP Server</h1>
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-outbound-system-b2b-data-mcp-1f723ca7/badge.svg)](https://www.tensorblock.co/mcp/servers/github-outbound-system-b2b-data-mcp-1f723ca7)


<p align="center">
  Hosted remote <strong>Model Context Protocol (MCP)</strong> server (Streamable HTTP + OAuth 2.1) for searching, sizing, and enriching <strong>424.5M+ active B2B contacts</strong>, <strong>27.7M+ companies</strong>, <strong>75.5M+ 90-day verified work emails</strong>, and <strong>50.8M mobile &amp; direct phone numbers</strong> directly inside Claude, ChatGPT, Cursor, VS Code, Windsurf, and Cline.
</p>

<p align="center">
  <a href="https://data.outboundsystem.com/signup"><strong>Start Free 5,000-Lead Trial</strong></a> ·
  <a href="https://data.outboundsystem.com/docs/mcp">MCP Docs</a> ·
  <a href="https://data.outboundsystem.com/docs/cli">CLI Docs</a> ·
  <a href="https://outboundsystem.com/unlimited-b2b-data">Pricing &amp; Speed</a> ·
  <a href="https://outboundsystem.com/blog/b2b-database-fill-rates-497m-contact-study">497.8M Fill-Rate Audit</a>
</p>

---

## Remote MCP Endpoint

| Property | Value |
| --- | --- |
| **Endpoint URL** | `https://api.data.outboundsystem.com/mcp` |
| **Transport** | Streamable HTTP |
| **Authentication** | OAuth 2.1 (PKCE + Dynamic Client Registration) or `Authorization: Bearer <API_KEY>` |
| **Companion Bulk CLI** | `npx @outboundsystem/cli` ([npm](https://www.npmjs.com/package/@outboundsystem/cli)) |
| **Free Trial** | 5,000 enriched leads, no credit card required ([Sign up](https://data.outboundsystem.com/signup)) |
| **Flat Pricing** | $199/mo Starter (10k leads/min) · $499/mo Growth (50k leads/min) · $999/mo Scale (250k leads/min) — zero credits, $0 extra for mobile phone numbers |

---

## Why Use Outbound System MCP?

- **Audited Coverage & Freshness:** `424.5M+` active company-linked contacts (`497.8M` indexed profiles), `75.5M+` strictly verified work emails (`99.1%` re-checked within the past 90 days), and `50.8M` mobile and direct phone numbers included flat at `$0` extra.
- **Zero-Lead Audience Sizing & Diagnostics:** Run `estimate_audience`, `people_filter_funnel`, and `diff_people_filters` for free before pulling a single row, and diagnose 0-lead filter conflicts in one step.
- **Outbound Intelligence Built In:** Filter by email provider (Google Workspace, Microsoft 365) and exclude strict security gateways (Proofpoint, Mimecast, Barracuda), generate transparent statistical lookalikes from 1 to 100 customer domains, extract multi-threaded buying committees across target accounts, query monthly job changes & funding triggers (`2.35M+` shifts/month), and rank accounts by live ATS hiring signals (`1.73M+` open postings on Scale).
- **Hybrid MCP + CLI Architecture:** Use OAuth MCP for interactive sizing, filter debugging, and sample previews, then run `npx @outboundsystem/cli` when exporting 10,000 to 50,000+ rows straight to CSV/JSON without burning LLM context tokens.

---

## Quick Connect

### Claude.ai & Claude Desktop
1. Open **Settings → Connectors → Add custom connector**.
2. Paste `https://api.data.outboundsystem.com/mcp`.
3. Click **Connect** and complete the OAuth 2.1 login in your browser.

### Claude Code
```bash
claude mcp add --transport http outbound-system https://api.data.outboundsystem.com/mcp
```

### Cursor (`~/.cursor/mcp.json`)
```json
{
  "mcpServers": {
    "outbound-system": {
      "url": "https://api.data.outboundsystem.com/mcp"
    }
  }
}
```

### VS Code / GitHub Copilot (`.vscode/mcp.json`)
```json
{
  "servers": {
    "outbound-system": {
      "type": "http",
      "url": "https://api.data.outboundsystem.com/mcp"
    }
  }
}
```

### ChatGPT (Apps & Connectors)
1. Open **Settings → Apps & Connectors → Create**.
2. Set the MCP server URL to `https://api.data.outboundsystem.com/mcp` with OAuth authentication.

### Cline / Windsurf
See [llms-install.md](./llms-install.md) for direct agent installation instructions and optional API-key header configuration.

---

## Companion CLI for Large Exports (`@outboundsystem/cli`)

Pulling 10,000+ leads through chat burns millions of LLM tokens. Pair the MCP server with the official npm CLI to stream large exports straight to disk:

```bash
npx @outboundsystem/cli login

# 1. Size your audience first (free, spends 0 leads)
npx @outboundsystem/cli estimate --title "VP Sales" --industry "Software Development" --country "United States" --min-employees 50 --verified --has-cell

# 2. Export straight to CSV (10,000 leads in ~1 min on Starter, ~12 sec on Growth)
npx @outboundsystem/cli search people --title "VP Sales" --industry "Software Development" --country "United States" --min-employees 50 --verified --has-cell --out vp-sales-us.csv

# 3. Bulk-enrich an existing CSV
npx @outboundsystem/cli enrich people --in my-leads.csv --out enriched.csv
```

---

## Available MCP Tools (20 Tools + 3 Guided Prompts)

### Prospecting, Sizing & Export
| Tool | Description |
| --- | --- |
| `search_people` | Search B2B contacts by title, seniority, department, geography (or US ZIP radius), company size, industry, tech stack, email provider/gateway, and verified contact channels. |
| `estimate_audience` | Preview exact match counts and breakdowns before pulling rows (free, consumes 0 leads). |
| `export_leads` | Generate a ready-to-download CSV or Excel export from confirmed search filters with automatic workspace net-new deduplication. |
| `search_companies` | Search 27.7M+ companies by industry, geography, headcount, revenue, funding, growth, tech stack, and description keywords. |
| `search_suggestions` | Resolve canonical filter values (`industries`, `job_levels`, `funding_stages`, technologies) before querying. |

### Enrichment & Account-Based Targeting
| Tool | Description |
| --- | --- |
| `enrich_person` | Look up a known person by LinkedIn URL or email and return all 165 profile fields. |
| `bulk_enrich_person` | Bulk-enrich a batch of contacts by LinkedIn URL and/or email in one call. |
| `enrich_company` | Look up a full company profile by domain or company name. |
| `bulk_enrich_company` | Bulk-enrich a list of company domains or names in one call. |
| `waterfall_search` | Find the single best decision maker per target company using a priority role cascade (e.g., Tier 1 VP Sales → Tier 2 Head of Sales → Tier 3 CEO). |
| `get_buying_committee` | Extract multi-threaded buying committees (economic buyer, champion, technical buyer) across target accounts in one call. |
| `find_lookalikes` | Paste 1 to 100 best-customer domains to receive transparent ICP criteria, editable filters, and 0–100 scored lookalike accounts. |

### Filter Diagnostics & Change Intelligence
| Tool | Description |
| --- | --- |
| `people_filter_funnel` | Stage-by-stage drop-off funnel (Geography → Industry → Size → Tech/Triggers → Role → Contactable) to pinpoint overly strict filters at 0 lead cost. |
| `diff_people_filters` | Compare two filter sets and return exact added/removed counts or only net-new contacts. |
| `search_changes` | Query monthly contact promotions, job changes, title shifts, and company funding/headcount events. |

### Live ATS Hiring Signals
| Tool | Description |
| --- | --- |
| `get_signals_taxonomy` | Browse the structured hiring-signal taxonomy (departments, functions, specialties, facets, buyer personas). |
| `search_hiring_signals` | Rank accounts by active ATS hiring signals (open requisitions, role longevity, repost patterns). |
| `list_job_postings` | Inspect live ATS job postings (title, department, days open, reposts, source URL) backing each company signal. |
| `define_target_role` | Define a custom plain-English target role evaluated against live ATS job postings. |
| `signals_status` | Check live freshness, board coverage, and indexed posting counts for the hiring-signals layer. |

### Built-In MCP Prompts
- `build_lead_list` — Clarifies your ICP, sizes interpretations with free estimates, and builds a verified export.
- `net_new_list` — Excludes existing CRM/CSV contacts before searching net-new buyers.
- `account_decision_makers` — Pulls the best decision maker per target account using `waterfall_search`.

---

## Example Prompts

- *"Count US VPs and Directors of Operations at 50–500 employee Logistics companies using Google Workspace or Microsoft 365 without Proofpoint or Mimecast, and preview 10 contacts with mobile phone numbers."*
- *"Run `people_filter_funnel` on my Fintech VP Engineering search to see which filter cut the audience down to zero."*
- *"Use `find_lookalikes` on these 15 customer domains, show me the match criteria, and find the buying committee at the top 25 matches."*
- *"Find SaaS companies between 50 and 300 employees actively hiring Account Executives right now via `search_hiring_signals`, then pull their VP of Sales."*

---

## Links & Legal

- **Product & Pricing:** https://outboundsystem.com/unlimited-b2b-data
- **Free 5,000-Lead Trial:** https://data.outboundsystem.com/signup
- **Documentation:** https://data.outboundsystem.com/docs/mcp · https://data.outboundsystem.com/docs/cli
- **Privacy Policy:** https://data.outboundsystem.com/privacy
- **Terms of Service:** https://data.outboundsystem.com/terms
- **License:** [MIT](./LICENSE)
