#!/bin/bash
# Update compound-engineering-plugin and gstack every 3 days
LOG="$HOME/.claude/update-plugins.log"
echo "=== $(date) ===" >> "$LOG"

cd "$HOME/.claude/plugins/marketplaces/compound-engineering-plugin" && git pull origin main >> "$LOG" 2>&1
cd "$HOME/gstack" && git pull origin main >> "$LOG" 2>&1

echo "" >> "$LOG"
