---
name: code-review
description: Use before declaring any code change done, before committing, or when asked to review code. Full checklists for correctness, robustness, responsive/RTL, content, and performance, ending in a Ship verdict.
---

# Skill: Code Review

The checklist for reviewing code quality before shipping. Run it on your
own work before declaring anything done, and on any diff you are asked to
review. Work through every section; do not sample.

## How to Review (process before checklist)

1. **Read the request first, then the diff.** The number one review
   finding is not a bug; it is a requirement that was silently dropped or
   half-done. List what was asked, tick each item off against the diff.
2. **Read the whole changed file, not just the changed lines.** A diff
   that looks fine in isolation can duplicate a function that already
   exists 40 lines up, or break an assumption stated in a comment above.
3. **Trace one real scenario end to end** through the changed code (a
   user fills the form and the network fails; a visitor lands on the
   Arabic page at 360px). Reviewing line by line finds typos; tracing
   scenarios finds bugs.
4. **Verify by running, not by reading,** whenever the environment
   allows. Serve the page, click the thing. A review that never executed
   the code gets a lower confidence label, and you must say so.
5. **Report findings in severity order:** (1) breaks functionality or
   loses a lead/customer, (2) breaks on some devices, languages, or
   failure paths, (3) violates project conventions, (4) polish. Lead with
   category 1. If there are no findings, say what you checked so the
   "looks good" carries weight.

## Checklist 1: Correctness

- Every requested item is present in the diff (list them, tick them).
- The happy path works: executed, not assumed.
- The failure paths work: network failure, invalid input, missing
  element, missing image. Each has a user-visible, helpful outcome.
- Edge inputs considered: empty string, very long string, Arabic text in
  a field styled for Latin, zero results, double-click on submit.
- No stale references: grep for every identifier, class, ID, filename,
  phone number, or URL that this change renamed or removed. Zero hits
  outside the diff, across ALL files (duplicated-markup projects break
  here constantly).
- Copy-paste integrity: if shared markup (header, footer, nav) changed,
  confirm the same change landed on every page file. `grep -L` for the
  new string across pages finds the stragglers.

## Checklist 2: Robustness

- Every DOM lookup is guarded before use, or provably exists on every
  page that loads the script.
- Every `fetch` checks `res.ok`, has a catch, restores UI state (button
  enabled, label restored) on failure, and shows the user a fallback.
- No user-derived string reaches `innerHTML`.
- Forms validate before sending; submit button cannot double-fire.
- Nothing depends on network success to leave the page usable.
- New listeners: correctly scoped (no listener piling up on re-run),
  passive where scroll-related, and not leaking work on every scroll or
  resize without need.

## Checklist 3: Conventions and Consistency

- Matches the project's existing patterns: token variables used instead
  of raw hex, existing utility classes reused instead of new near
  duplicates, file section order respected, same naming style.
- No new dependency, framework, or build step introduced into a
  no-build project.
- Placeholder/image pattern of the project followed for any new image
  slot (onerror labeled placeholder plus prompt file where the project
  requires it).
- Comments explain constraints ("listener sits on parent link only so
  child links still navigate"), not narration ("add event listener").
- No debug remnants: `console.log`, commented-out blocks, TODO, lorem
  ipsum, test values (grep for each).
- Diff is minimal: no reformatting of untouched lines, no drive-by
  refactors hiding the real change.

## Checklist 4: Responsive, RTL, and Accessibility

- Renders at 360px with no horizontal scroll; at 768px and 1280px
  without breakage. Actually looked at, not inferred.
- New CSS uses logical properties (inline-start/end) unless the property
  must not flip; no new `margin-left`/`right` in bilingual projects.
- If the project has Arabic pages: the change is mirrored there, RTL
  rendering checked, no letter-spacing applied to Arabic, mixed-direction
  fragments wrapped.
- Images have alt, dimensions, and lazy loading below the fold.
- Interactive elements are real buttons/links, reachable by keyboard,
  with visible focus; tap targets 44px+.
- Color contrast of any new text/background pair passes at a glance
  (4.5:1 body, 3:1 large text); when in doubt, compute it.

## Checklist 5: Content and Metadata (marketing sites)

- Visible copy obeys brand rules (for this account: no dashes and no
  underscores in marketing copy).
- Phone numbers, emails, prices, and addresses match the source of truth
  exactly, everywhere they appear (grep the old and the new value).
- New page has: unique title, unique meta description, canonical, OG
  tags, sitemap entry, and its nav/footer links on every other page.
- No fabricated claims, testimonials, or numbers in new copy.

## Checklist 6: Performance

- New images are sized to their slot and compressed; total new page
  weight still under budget (~500KB target, 1MB hard).
- No new render-blocking resources; scripts `defer`; at most the
  existing font families.
- No layout shift introduced (dimensions present, nothing injected above
  existing content).

## Verdict Labels

End every review with exactly one of:
- **Ship.** All checklists pass; say which verification was actually
  executed vs read-only.
- **Ship after fixes.** List the blocking items only; everything else
  goes in a non-blocking notes list.
- **Do not ship.** A category 1 finding exists; name it first, with the
  scenario that triggers it.

Never end a review with an unlabeled list of observations; the author
needs a decision.

## Common Mistakes to Avoid (as reviewer)

- Reviewing the diff without rereading the request (misses dropped
  requirements, the most common defect).
- Approving code you did not run while implying you ran it.
- Flooding the author with 20 equal-weight nitpicks that bury the one
  real bug. Severity order, always.
- Checking only the English/desktop/happy variant of a change that has
  Arabic/mobile/failure variants.
- Trusting that a grep you did not actually run "would probably" come
  back clean. Run it.
- Reviewing your own work with less rigor than a stranger's. The
  checklist exists precisely because the author is blind to their own
  gaps.
