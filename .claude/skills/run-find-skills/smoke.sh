#!/usr/bin/env bash
# Smoke test for the `skills` CLI that find-skills' SKILL.md drives.
# Usage (from repo root): bash .claude/skills/run-find-skills/smoke.sh
set -euo pipefail
REPO=$(cd "$(dirname "$0")/../../.." && pwd)
W=$(mktemp -d); trap 'rm -rf "$W"' EXIT
strip(){ sed 's/\x1b\[[0-9;]*[A-Za-z]//g'; }
S="npx -y skills"
cd "$W"; git init -q .
echo "== init";   $S init demo-skill 2>&1 | strip | tail -3; test -f demo-skill/SKILL.md
echo "== add";    timeout 120 $S add "$REPO" -a claude-code -y 2>&1 | strip | grep -E 'Installed|find-skills'
test -f .claude/skills/find-skills/SKILL.md
echo "== list";   $S list 2>&1 | strip | grep -q 'find-skills' && echo ok
echo "== remove"; $S remove find-skills -y 2>&1 | strip | tail -3
test ! -e .claude/skills/find-skills && echo removed
echo "== find (needs skills.sh)"
out=$(timeout 60 $S find react 2>&1 | strip | head -5)
echo "$out"
echo "$out" | grep -q 'No skills found' && echo "WARN: find returned nothing - skills.sh probably blocked by the sandbox proxy" || true
echo "SMOKE OK"
