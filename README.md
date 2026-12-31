# ElevenYellow Homebrew Tap

Official Homebrew tap for [Jarbird](https://jarbird.com/) open-source developer CLIs.

## Install `openrouter-bill-diff` (Recommended)

Audit your real last 30 days of local Claude Code or Codex usage against live Jarbird vs OpenRouter list rates and OpenRouter's 5.5% card deposit fee. Runs 100% locally with zero telemetry, zero API keys, and zero prompt text read or uploaded. Also installs the `openrouter-bill-diff-mcp` stdio MCP server.

```bash
brew install elevenyellow/tap/openrouter-bill-diff
```

### Quick Usage

```bash
# Audit your local ~/.claude/projects/**/*.jsonl usage (last 30 days)
openrouter-bill-diff --claude-code

# Audit local Codex session logs (~/.codex/sessions/**/*.jsonl)
openrouter-bill-diff --codex

# Preview a realistic 30-day heavy Claude Code savings receipt with no local logs
openrouter-bill-diff --claude-code --demo

# Output a shareable Markdown receipt or structured JSON
openrouter-bill-diff --claude-code --days 30 --markdown
openrouter-bill-diff --claude-code --days 30 --json

# Run the read-only stdio MCP server
openrouter-bill-diff-mcp
```

## Install `jarbird-audit`

Estimate OpenRouter vs Jarbird LLM token costs or reprice an exported OpenRouter activity CSV from Python:

```bash
brew install elevenyellow/tap/jarbird-audit
```

```bash
jarbird-audit --model anthropic/claude-sonnet-5.6 --in-m 25 --out-m 5
jarbird-audit --csv openrouter_activity.csv --json
```

## Privacy, Pricing, and Links

- Jarbird charges 0% beta markup capped at OpenRouter list prices, with 0% deposit fee USDC top-ups from $1 on Base, Polygon, or Arbitrum ($10 minimum on Ethereum).
- Ordinary audited discount relays may observe prompts. Pass header `X-Jarbird-ZDR: true` (on `https://jarbird.com/anthropic`) or `{"provider": {"zdr": true}}` (on `https://jarbird.com/api/v1`) to pin sensitive traffic to OpenRouter Zero Data Retention at list price ([jarbird.com/safety/](https://jarbird.com/safety/)).
- Interactive cost calculator: [jarbird.com/calculator/](https://jarbird.com/calculator/)
- Source repository and MCP toolkit: [elevenyellow/openrouter-vs-jarbird-live](https://github.com/elevenyellow/openrouter-vs-jarbird-live)
