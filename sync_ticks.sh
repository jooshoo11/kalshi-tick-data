#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
git add -A
if git diff --cached --quiet; then
    echo "No new tick data to commit."
    exit 0
fi
git commit -m "chore(ticks): sync recorded ticks ($(date -u '+%Y-%m-%d %H:%M:%S UTC'))"
git push origin main
