#!/bin/sh
# Claude Code spend today (local time) across all sessions on this machine, priced at API rates.
# Used by ccstatusline's custom-command widget. Reads ~/.claude/projects logs via ccusage.
export PATH="/opt/homebrew/bin:$PATH"
cost=$(ccusage daily --since "$(date +%Y%m%d)" --json --offline 2>/dev/null | jq -r '.totals.totalCost // 0')
printf 'Today: $%.2f\n' "${cost:-0}"
