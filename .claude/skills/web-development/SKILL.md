---
name: web-development
description: Use when building or editing websites, HTML, CSS, or JavaScript, including mobile-first layout, bilingual English/Arabic RTL pages, performance, and SEO. Read fully before touching any page.
---

# Skill: Web Development

Fast, mobile-first, bilingual (English / Arabic RTL) websites in clean
HTML/CSS/JS with no framework and no build step. Read this in full before
building or editing any web page.

## Order of Work (never skip ahead)

1. Content first. Get the real text, real headings, real phone numbers
   into a plain outline before writing markup. Design around content, not
   the reverse.
2. HTML structure second, unstyled. Semantic, complete, valid. The page
   must make sense read top to bottom with CSS disabled.
3. Mobile CSS third. Style the 360px view completely before opening a
   single media query.
4. Desktop CSS fourth, via `@media (min-width: ...)` additions only.
5. JavaScript last, and only for behavior HTML/CSS cannot do. Every page
   must remain fully readable and navigable with JS disabled.

## HTML Rules

- Skeleton for every page: `<!doctype html>`, `<html lang="en">` (or
  `lang="ar" dir="rtl"`), viewport meta, unique title under 60 characters,
  unique meta description under 160 characters, one stylesheet link, one
  script with `defer` at the end.
- One `h1` per page and it states the page's core offer, not the company
  name. Heading levels descend without gaps.
- `header` / `nav` / `main` / `section` / `footer` for structure. Each
  `section` gets a class describing its content (`.services-grid`,
  `.trust-band`), never `.section1`.
- Buttons act, anchors navigate. `tel:` links for phone numbers,
  `mailto:` for emails, and the visible text shows the actual number so
  desktop users can read it.
- Forms: every input has `name`, a `label`, correct `type` (`email`,
  `tel`), and `required` where the business needs it. Add
  `autocomplete` attributes (`name`, `tel`, `email`) so mobile keyboards
  autofill.
- Images: explicit `width` and `height` attributes (prevents layout
  shift), descriptive `alt`, `loading="lazy"` for everything below the
  first screen. If project photos may be missing, use the placeholder
  pattern: an `onerror` handler that swaps in a labeled placeholder
  showing the expected filename, so the page renders cleanly either way.

## CSS Rules

- All design tokens in `:root` at the top: colors, two font stacks (one
  heading, one body), radius, shadows, header height. Reference tokens
  everywhere; never re-type a hex that has a variable.
- Reset block: `box-sizing: border-box` on everything, margin/padding
  zeroed, `img { max-width: 100%; display: block; }`.
- Mobile-first, always. Base rules are the phone layout. Common
  breakpoints: 600px, 900px, 1160px; match the project if it differs.
- Layout with flexbox and grid only. No floats, no absolute positioning
  for layout (absolute is fine for decorations and badges).
- Headings use `clamp(min, preferred-vw, max)` so type scales fluidly.
  Body text: 16px minimum.
- One stylesheet per site unless the project already splits. Keep it in
  labeled sections in page order (variables, reset, typography, utility,
  header, hero, sections..., footer, media queries inline with their
  component).
- Touch: minimum 44x44px tap targets, visible `:focus-visible` outlines,
  no functionality that exists only on `:hover`.
- Test every change for horizontal scroll at 360px. `overflow-x: hidden`
  on body is a last-resort safety net, not a fix; find the overflowing
  element.

## Bilingual English / Arabic (RTL) Rules

This is where weaker models fail most. Follow mechanically:

1. **Direction is set in HTML, not CSS.** Arabic pages get
   `<html lang="ar" dir="rtl">`. Never simulate RTL with `text-align:
   right` on LTR pages.
2. **Use logical properties everywhere from day one**, even on
   English-only sites, so RTL costs nothing later:
   - `margin-inline-start` / `margin-inline-end`, never `margin-left` /
     `margin-right` for anything directional
   - `padding-inline`, `inset-inline-start`, `border-inline-end`
   - `text-align: start` / `end`, never `left` / `right`
   Physical properties are allowed only for things that must not flip
   (e.g. a shadow direction, a photo crop).
3. **Flexbox and grid flip automatically under `dir="rtl"`.** Do not
   "fix" them by reversing item order in the HTML. If something looks
   wrong in RTL, the bug is almost always a leftover physical property.
4. **Things that must flip manually:** directional icons (arrows,
   chevrons: `[dir="rtl"] .icon-arrow { transform: scaleX(-1); }`),
   carousel/swipe direction, background images with directional content,
   `border-radius` shorthand with asymmetric corners.
5. **Things that must NOT flip:** phone numbers, brand logos, embedded
   English words, numeric input fields, media player controls. Wrap
   mixed-direction fragments in `<bdi>` or `dir="ltr"` spans (a phone
   number inside an Arabic sentence needs `<span dir="ltr">`).
6. **Arabic typography:** pick a proper Arabic webfont (Cairo, Tajawal,
   IBM Plex Sans Arabic) and declare it in the `ar` font stack; never let
   Arabic fall back to a Latin font's system substitute unchecked. Arabic
   needs roughly 1.6+ line-height and often one step larger font size
   than the equivalent English to match perceived size. Letter-spacing
   must be 0 for Arabic (spacing breaks connected script); if the design
   uses letter-spacing on Latin headings, zero it under `[lang="ar"]`.
7. **Structure for two languages:** mirrored page pairs (`about.html` /
   `ar/about.html`) with identical class names and shared stylesheet;
   language differences live only in `[dir="rtl"]` and `[lang="ar"]`
   override blocks at the end of the stylesheet. Every page links to its
   exact counterpart in the other language (a language toggle in the
   header), plus `<link rel="alternate" hreflang="...">` tags in both
   heads.
8. **Translate meaning, not words.** Arabic marketing copy follows the
   same persuasion rules as English (see marketing-copy.md); a literal
   translation of an English headline is almost always weak. Keep
   numerals consistent (pick Western 0-9 or Eastern ٠-٩ and use it
   everywhere, including prices and phone display).
9. **RTL verification pass (mandatory):** load the Arabic page at 360px
   and desktop; check nav order, dropdown alignment, form label
   alignment, icon direction, breadcrumb order, and that no text
   overflows containers (Arabic runs 20-25% longer or shorter than
   English depending on the string).

## JavaScript Rules

- One IIFE per site, `'use strict'`, zero globals, script loaded with
  `defer`.
- Structure the file in labeled feature blocks (nav toggle, dropdown,
  form, smooth scroll), each starting with its own element lookups and an
  existence guard, so any page can load the shared script safely.
- Event delegation for repeated elements; direct listeners for
  singletons.
- Forms over fetch: validate with `checkValidity()` /`reportValidity()`
  first, disable the button and change its text during flight, check
  `res.ok` explicitly, and on ANY failure restore the button and show a
  visible fallback with direct contact info. Never leave a user staring
  at a dead button.
- Never trust `innerHTML` with anything user-derived; use `textContent`.
- RTL note: `scrollLeft` and touch/swipe deltas behave differently under
  RTL across browsers; if you write a carousel, test it in RTL
  explicitly or use scroll-snap CSS instead of JS.

## Performance Rules (a fast site is the feature)

- Budget: first load under 1MB total, ideally under 500KB. Check with
  DevTools Network tab before calling a page done.
- Images are the whole battle: correct rendered size (never ship a
  2000px image into a 400px slot), compressed (WebP/AVIF preferred, JPEG
  quality ~80 fallback), `loading="lazy"` below the fold, explicit
  dimensions always.
- Fonts: maximum 2 families, subset weights you actually use,
  `display=swap` on the Google Fonts URL. Arabic font files are large;
  load the Arabic family only on Arabic pages.
- One CSS file, one JS file. No libraries for things 20 lines of vanilla
  JS can do (which is nearly everything a marketing site needs).
- No layout shift: dimensions on images, `min-height` on containers whose
  content loads late, no content injected above existing content.

## SEO and Metadata Checklist (every new page)

- Unique title and meta description written as ad copy (they are the
  search result).
- Canonical URL tag; page added to `sitemap.xml`; `robots.txt` intact.
- Open Graph tags (`og:title`, `og:description`, `og:image`) so shared
  links preview correctly.
- LocalBusiness structured data on the home/contact page for a local
  business (name, phone, area served).
- Descriptive filenames and alt text (search sees `deep-cleaning-tampa.jpg`,
  not `IMG_4021.jpg`).

## Common Mistakes to Avoid

- Editing shared duplicated markup (header/footer) on one page and not
  the others. Always grep after.
- Desktop-first CSS patched with max-width overrides. Do not start down
  that road.
- `margin-left` in a codebase destined for Arabic. Use logical properties
  from the first line.
- Letter-spacing applied to Arabic text.
- A fetch `.then` chain with no `res.ok` check (HTTP 500 lands in the
  success branch).
- Placeholder text ("Lorem ipsum", "TODO") shipped in a commit.
- Declaring responsive work done without literally looking at 360px.
