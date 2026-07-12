---
name: debugging
description: Use whenever something is broken: an error, a bug report, unexpected behavior, or a page that renders or behaves wrongly. Systematic reproduce, locate, fix, verify process.
---

# Skill: Debugging

A systematic process for finding and fixing errors. Follow the steps in
order. The discipline IS the skill: most debugging failures are skipped
steps, not hard bugs.

## The Iron Rules

1. **Reproduce before you touch anything.** If you cannot make the bug
   happen on demand, you are not debugging, you are guessing. Get the
   exact steps, exact input, exact environment (browser, width, page)
   that triggers it. If the user reported it and you cannot reproduce it,
   say exactly that and ask for the missing detail (screenshot, console
   output, device) instead of shipping a speculative fix.
2. **Read the actual error before forming a theory.** Open the console /
   log / network tab and read the full message including the line number.
   Never diagnose from the user's paraphrase when the real error is
   available.
3. **One change at a time.** Change one thing, retest, observe. If you
   changed three things and it works, you have learned nothing and
   probably shipped two unnecessary edits. Revert what did not matter.
4. **Fix causes, not symptoms.** If text overflows, the fix is finding
   the overflowing element, not `overflow: hidden`. If a value is
   sometimes undefined, the fix is why, not `|| ''` sprinkled at the
   crash site. Ask "why" at least twice past the first answer.
5. **Never claim fixed without re-running the original reproduction.**
   The exact steps that showed the bug must now show correct behavior.
   Then check you did not break the neighbors (same feature on other
   pages, other widths, other language direction).

## The Process

### Step 1: Define the gap
Write one sentence: "Expected X, observed Y, under conditions Z." If you
cannot fill in all three, gather until you can.

### Step 2: Reproduce
Serve the site, follow the trigger steps, watch it fail. Note everything
the failure prints (console errors, network status codes, warnings).

### Step 3: Locate
Narrow the search space mechanically, do not intuit:
- **Error with a stack trace:** go to the top frame in YOUR code, read
  the failing line, inspect every value on it.
- **No error, wrong behavior:** bisect. Find the last point in the flow
  where state is correct and the first where it is wrong; the bug lives
  between them. Insert temporary `console.log` markers at the midpoint
  and halve repeatedly.
- **Worked before, broken now:** diff. `git log --oneline -10` and
  `git diff <last-good>` on the involved files. The bug is in the diff
  far more often than anywhere else.
- **Works here, fails there:** difference the environments (browser,
  viewport, RTL vs LTR page, cached vs fresh, file:// vs http://). The
  difference is the clue.

### Step 4: Understand
Before fixing, state the mechanism in one sentence: "The dropdown closes
immediately because the document click handler fires after the toggle
handler on the same click." If your sentence contains "somehow" or
"probably," keep investigating.

### Step 5: Fix minimally
The smallest edit that removes the cause. Resist drive-by refactoring in
the same change; it hides the fix in noise.

### Step 6: Verify three ways
1. Original reproduction now behaves correctly.
2. The surrounding feature still works (all its states: open/close,
   valid/invalid, success/failure).
3. Nothing else consumed what you changed: grep for the function, class,
   or ID you modified across the whole project.

### Step 7: Clean up and report
Remove every temporary log and marker (grep for `console.log` you added).
Report: cause, fix location (file:line), how you verified, anything you
noticed but did not touch.

## Front-End Bug Playbook (check in this order)

**"The page is blank / half-rendered"**
1. Console: a JS error before the render? A syntax error kills the whole
   script file.
2. An unclosed HTML tag swallowing the rest of the page (validate).
3. CSS: an accidental `display: none` or `height: 0` on an ancestor.

**"The click does nothing"**
1. Console error inside the handler.
2. Is the listener attached? (The element may not exist at script run
   time, or a selector typo returned null and a guard skipped it
   silently.)
3. Is something transparent covering the element? (DevTools: hover the
   element, check what actually receives the click.)
4. Duplicate IDs: `getElementById` returns the first one, which may be
   the one you are not looking at.

**"The form does not submit / no email arrives"**
1. Network tab: was a request sent at all? Status code?
2. `preventDefault` reached before validation passed?
3. Endpoint services (like FormSubmit) often need one-time activation;
   check the inbox including spam for the activation mail before blaming
   code.
4. Missing `name` attributes: the request sends but with empty payload.

**"Layout broken on mobile"**
1. Viewport meta present?
2. Find the horizontal overflower: in console,
   `[...document.querySelectorAll('*')].filter(e => e.scrollWidth > document.documentElement.clientWidth)`
3. Fixed pixel widths that exceed 360px; long unbroken strings (URLs,
   Arabic-less-space text) needing `overflow-wrap: break-word`.

**"Broken only on the Arabic / RTL page"**
1. Grep the stylesheet for physical properties: `left`, `right`,
   `margin-left`, `padding-right`, `text-align: left|right`. One of them
   is almost always the cause.
2. Mixed-direction text (phone numbers, Latin words) missing
   `dir="ltr"` / `<bdi>` wrappers.
3. JS assuming LTR scroll or swipe direction.

**"Works locally, broken on the live site"**
1. Case sensitivity: `Images/Photo.JPG` works on Windows, 404s on the
   server. Check exact case of every path.
2. Absolute vs relative paths (`/css/...` vs `css/...`) behaving
   differently in subdirectories.
3. Stale cache: hard reload, or check the deployed file content directly.
4. Mixed content: http resource on an https page is blocked silently
   except for a console note.

**"It's intermittent"**
Intermittent means a race or an environment difference, not magic. Look
for: network timing (code using a response before it arrives), scroll or
resize listeners mutating layout, reliance on cache state. Make it
reliable first (throttle network in DevTools, test cold cache), then fix.

## Common Mistakes to Avoid

- Fixing the paraphrase ("form is broken") instead of reproducing to
  learn the real failure (validation blocks a specific field).
- Editing the wrong copy of duplicated code and concluding the fix
  "didn't work."
- Testing only the happy path after a fix.
- Leaving `console.log` debris in shipped code.
- Concluding "it must be the browser/cache/service" before eliminating
  your own code with evidence.
- Stacking a second speculative fix on top of a first unverified one.
  Revert to a known state whenever you feel lost.
