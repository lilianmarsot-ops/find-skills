---
name: run-find-skills
description: Run, test, and smoke-check the find-skills agent skill and the `npx skills` CLI it drives (init, add, list, remove, find). Use when asked to run, start, build, test or verify find-skills.
---

# Run find-skills

This repo is a single `SKILL.md` (no build, no app). "Running" it means driving the `skills` CLI (`npx skills`, v1.11 verified) that the skill instructs agents to use. Paths are relative to the repo root.

## Prerequisites
Node 22 + npm (preinstalled). `npx -y skills` fetches the CLI on demand.

## Run (agent path)
```bash
bash .claude/skills/run-find-skills/smoke.sh
```
It works in a temp git repo: `skills init`, `skills add <this repo> -a claude-code -y` (checks `.claude/skills/find-skills/SKILL.md` appears), `skills list`, `skills remove find-skills -y`, then `skills find react`. Ends with `SMOKE OK`; takes ~1 min cold.

## Gotchas
- **`skills find` needs skills.sh.** In the default sandbox the proxy returns 403 for `skills.sh:443`, and the CLI then prints `No skills found for "..."` with exit 0 (misleading, not an empty index). The smoke script prints a WARN. Allowing the host `skills.sh` in the environment's network settings fixes it. Not verified with the host allowed.
- `add` with a local path copies the skill; use `-a claude-code -y` to avoid interactive agent/scope prompts.
- CLI output has ANSI codes and spinners; strip with `sed 's/\x1b\[[0-9;]*[A-Za-z]//g'`.
- Run from a throwaway dir, not the repo: `add` writes `.claude/skills/` into the cwd.

## Human path
`npx skills find` with no query is interactive (TTY); useless headless.
