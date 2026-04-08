# claude-tool-stats

Visualize token consumption per tool in Claude Code.

Parses conversation logs (JSONL) under `~/.claude/projects/` and shows how many tokens each tool consumed over 1-day, 7-day, and 30-day windows.

## Output

```
Claude Code Tool Token Usage
══════════════════════════════════════════════════════════════════════════════════════

  1 Day (2026-04-08)              7 Days (04-02 ~ 04-08)          30 Days (03-10 ~ 04-08)
  9 sessions                      30 sessions                     126 sessions
  ──────────────────────────────   ──────────────────────────────   ──────────────────────────────
  Tool            Tokens     %    Tool            Tokens     %    Tool            Tokens     %
  text_only         733K  32.3%   text_only         4.0M  30.4%   text_only        11.4M  26.1%
  Bash              477K  21.0%   Bash              2.3M  17.2%   Bash              6.8M  15.6%
  Read              347K  15.3%   Read              2.1M  16.3%   Agent             5.7M  13.1%
  Agent             266K  11.7%   Agent             1.7M  12.7%   Read              5.7M  13.0%
  Edit              121K   5.3%   Write             771K   5.8%   Write             3.5M   8.1%
  ...                              ...                              ...
  ──────────────────────────────   ──────────────────────────────   ──────────────────────────────
  Total: 2.3M                     Total: 13.2M                    Total: 43.8M
```

## Installation

### Option A: Plugin (recommended)

```bash
claude plugin marketplace add <owner>/claude-tool-stats
claude plugin install tool-stats@claude-tool-stats
```

> Note: Not yet published to the marketplace.

### Option B: Manual install

```bash
git clone https://github.com/<owner>/claude-tool-stats.git
cd claude-tool-stats
bash plugin/install.sh
```

This installs the script to `~/.claude/bin/claude-tool-stats`.

### Option C: Use directly in this project

Clone the repository and launch Claude Code from inside it. The slash command `/tool-stats` will be available immediately.

## Usage

**Slash command (inside Claude Code)**

```
/tool-stats
/tool-stats --top 5
/tool-stats --project FormPilot
```

**CLI**

```bash
claude-tool-stats
claude-tool-stats --top 5
claude-tool-stats --project FormPilot
claude-tool-stats --no-cache
```

## Options

| Option | Description | Default |
|---|---|---|
| `--top N` | Show only top N tools per period | 10 |
| `--project KEYWORD` | Filter by project path keyword | none |
| `--no-cache` | Ignore cache and re-parse all logs | - |
| `--no-color` | Disable ANSI color output | - |

## How it works

- **Data source**: JSONL conversation logs under `~/.claude/projects/`
- **Token attribution**: Identifies the tool from `tool_use` in each message and attributes `usage.tokens` to it. When multiple tools appear in a single message, tokens are split evenly.
- **Cache**: Stored at `~/.claude/usage-data/tool-stats-cache.json`. Automatically invalidated and regenerated when source files change.
- **Periods**: 1 day / 7 days / 30 days

## Requirements

- Python 3.8+
- No external dependencies (standard library only)
- Claude Code installed (required as the data source)

## License

MIT
