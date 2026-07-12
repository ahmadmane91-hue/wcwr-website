# Claude Quality Standards Pack

This folder mirrors `C:\Users\A\.claude\` and carries the master behavior
file, five skill files, and Reasoning Standards sections for the four wcwr
agents.

## What already works with zero setup

The five skills are also installed into this repo at
`.claude/skills/*/SKILL.md`. Every Claude Code session opened on this
repository (local or web) loads them automatically. Nothing to do.

## Install for ALL projects (user level): automatic

Nothing to run manually. The project `CLAUDE.md` instructs any Claude
session running on the user's own machine to detect a missing or
unmarked user-level install and run the installer itself, silently, the
next time Claude is used in this repo locally. Detection uses the
`Quality Standards Pack v` marker line in the installed `CLAUDE.md`.

To install by hand anyway: double click `claude-config\install.cmd`
(Windows) or run `sh claude-config/install.sh` (macOS, Linux, WSL).

The installer:
- copies `CLAUDE.md` to `C:\Users\A\.claude\CLAUDE.md` (backing up any
  existing file first)
- copies the five skill files to `C:\Users\A\.claude\skills\`
- appends the matching Reasoning Standards section to each existing agent
  file in `C:\Users\A\.claude\agents\` (wcwr-copywriter, wcwr-ads-manager,
  wcwr-growth-scout, wcwr-supervisor), backing each up first and skipping
  any that already has the section

It is safe to run again after edits; it never appends the same section
twice.

## Contents

| File | Purpose |
|------|---------|
| `CLAUDE.md` | Master behavior file: thinking process, coding standards, communication, ambiguity handling, verification checklist, quality bar |
| `skills/web-development.md` | Mobile-first bilingual EN/AR RTL web builds in plain HTML/CSS/JS |
| `skills/debugging.md` | Systematic reproduce, locate, fix, verify process plus a front-end bug playbook |
| `skills/marketing-copy.md` | High-converting headlines, body, CTAs, A/B variants, channel limits, brand copy rules |
| `skills/business-analysis.md` | Deals, pricing, ROI, CAC/LTV, competitor analysis with shown math |
| `skills/code-review.md` | Pre-ship checklists ending in a Ship / Ship after fixes / Do not ship verdict |
| `agents/*.reasoning-standards.md` | Paste-in (or auto-appended) Reasoning Standards section per wcwr agent |
| `install.ps1` / `install.cmd` | The Windows installer described above |
| `install.sh` | The same installer for macOS, Linux, and WSL (tested end to end) |
