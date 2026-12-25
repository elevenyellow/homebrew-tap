# ElevenYellow Homebrew Tap

Official Homebrew tap for [Jarbird](https://jarbird.com/) open-source developer CLIs.

## Install `jarbird-audit`

Estimate OpenRouter vs. Jarbird LLM token costs from public, keyless rates (no API key or inference required):

```bash
brew install elevenyellow/tap/jarbird-audit
```

### Quick Usage

```bash
# Inspect CLI options
jarbird-audit --help

# Estimate monthly spend for a model (live public sightings feed, zero API keys)
jarbird-audit --model anthropic/claude-sonnet-5.6 --in-m 25 --out-m 5

# Reprice an exported OpenRouter activity CSV
jarbird-audit --csv openrouter_activity.csv --json
```

## Notes & Links

- Source repository & full toolkit (MCP server, GitHub Action, Dify plugin, live spreads calculator): [elevenyellow/openrouter-vs-jarbird-live](https://github.com/elevenyellow/openrouter-vs-jarbird-live)
- Live comparator: [jarbird.com/compare/](https://jarbird.com/compare/)
- Relay safety & Zero Data Retention (`provider.zdr: true`) limits: [jarbird.com/safety/](https://jarbird.com/safety/)
