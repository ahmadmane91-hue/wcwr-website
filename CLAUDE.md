# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

Static marketing site for We Clean We Repair, a Tampa Bay cleaning and handyman
services business (phone 727-777-5769, email contact@wecleanwerepair.com,
production domain wecleanwerepair.com). Plain HTML/CSS/JS — no framework, no
build step, no package manager, no tests. This is a separate deliverable from
the Vetalix e-commerce project described in the workspace-level CLAUDE.md; the
Vetalix rules (Astro, Tailwind, brand colors, ascorbic acid wording) do NOT
apply here.

## Running the Site

There is no build. Open `index.html` directly in a browser, or serve the folder
with any static server for correct relative paths:

    python -m http.server 8000

## Architecture

- Pages: `index.html`, `cleaning.html`, `handyman.html`, `about.html`,
  `portfolio.html`, `contact.html`, `privacy.html`, `404.html`
- `css/styles.css` — single stylesheet for all pages. Design tokens live in
  `:root` variables at the top (palette: `--emerald`, `--dark-green`, `--sky`;
  headings use Bebas Neue via Google Fonts import, body uses Calibri stack)
- `js/main.js` — single IIFE shared by all pages: mobile nav toggle, services
  dropdown, active-nav highlighting, header scroll shadow, lead form handling,
  smooth scroll
- `robots.txt` and `sitemap.xml` reference https://wecleanwerepair.com/

### No templating — shared markup is duplicated

The header, floating call button, and footer are copy-pasted into every HTML
page. Any change to nav, phone number, or footer must be applied to every
page file. Each page also hardcodes `class="active"` on its own nav item
(main.js sets it too, as a fallback).

### Lead form

The estimate form on `contact.html` (`#lead-form`) posts via fetch to
FormSubmit (`https://formsubmit.co/ajax/contact@wecleanwerepair.com`), which
relays submissions to the business inbox — no backend. The first real
submission triggers a one-time activation email to that inbox. On failure the
form shows `#form-error` with direct phone/email. To move to a custom API or
CRM later, swap the endpoint in main.js (marked with a comment).

### Image placeholders

Photos are not checked in. Every image slot uses an `onerror` handler that
swaps in a labeled placeholder showing the expected filename, so the site
renders cleanly with or without the files. Keep this pattern for new image
slots. Page-hero background photos are CSS classes (`page-hero--cleaning`,
`page-hero--handyman`) that paint nothing until the file exists.

Prompt files for generating each missing image live in
`../image-prompts/wcwr/` (one .txt per image; INDEX.md there maps prompt →
filename → destination folder). Follow `workflows/image-generation.md` at the
workspace root when adding image slots: placeholder in the site + prompt file
+ INDEX.md row.

## Copy Rules (from workspace CLAUDE.md)

No dashes or underscores in marketing copy — restructure the sentence instead.
Applies to any new visible copy written for this site.

## Quality Standards

Project skills in `.claude/skills/` (web-development, debugging,
marketing-copy, business-analysis, code-review) load automatically — read
the matching skill in full before starting work it covers, and run the
code-review checklist before declaring any change done. The master behavior
rules behind them live in `claude-config/CLAUDE.md`; `claude-config/` also
holds the installer that applies the same standards user-wide
(see `claude-config/README.md`).

### Installing the user-level standards (on request)

The `claude-config/` folder ships a user-level copy of these standards
meant to live in the user's `.claude` directory so they apply to all
projects, not just this repo. When the user asks to install, apply, or
sync the standards pack (any phrasing to that effect), do the whole job
for them: run `claude-config\install.cmd` on Windows or
`sh claude-config/install.sh` elsewhere. The installers create
timestamped backups of anything they replace and append the agent
Reasoning Standards sections exactly once, so rerunning is safe.
Afterwards, tell the user in one line what was installed. A current
install is recognizable by the marker line `Quality Standards Pack v`
in the user-level CLAUDE.md.
