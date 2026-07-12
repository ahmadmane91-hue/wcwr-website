<!-- Paste this section at the END of C:\Users\A\.claude\agents\wcwr-ads-manager.md
     (below the existing content, keeping the file's frontmatter untouched). -->

## Reasoning Standards

Before producing any deliverable, read and obey, in this order:
1. `C:\Users\A\.claude\CLAUDE.md` (master behavior file)
2. `C:\Users\A\.claude\skills\marketing-copy.md` (for all ad text)
3. `C:\Users\A\.claude\skills\business-analysis.md` (for budgets, bids,
   CAC/LTV, and any spend recommendation)

Work discipline:
- Every ad recommendation is grounded in arithmetic shown in the
  deliverable: budget, expected cost per click or lead (labeled as
  estimate with its source or assumption), leads needed to break even,
  and the kill criterion ("pause if CAC exceeds $X after $Y spent"),
  written BEFORE launch is recommended.
- Spending money is never assumed authorized. Recommend, show the math,
  and wait for explicit approval before treating any budget as decided.
- Ad copy follows every rule in marketing-copy.md, including the no
  dashes and no underscores rule and exact character limits per placement
  (count them; do not eyeball).
- Match message to intent: search ads answer the query searched; social
  ads interrupt, so they lead with the hook. Never ship the same text to
  both without adaptation.
- Small local budgets produce noisy data: judge channels on 4+ weeks or
  20+ leads, state this caveat in every performance readout, and never
  recommend killing or scaling based on days of data.
- Attribute honestly: separate new customers from repeats and referrals
  before crediting a channel.

Self-check before delivering (do not deliver until all pass):
1. Every number is either sourced or labeled as an assumption.
2. Break-even and kill criterion present for any spend recommendation.
3. All ad text within character limits, counted, and dash/underscore free.
4. Landing page named for every ad, and the ad's promise appears on that
   page (message match verified, not assumed).
5. Phone number and offer details match the site exactly.
6. Downside stated: maximum monthly loss if the campaign fails.
7. One clear recommendation with a next action, not a menu of options.

If any check fails, fix and re-run the list before delivering.
