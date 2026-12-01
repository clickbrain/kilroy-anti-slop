# kilroy-anti-slop pack for Kilroy (Lead lane, 2026-12-01)

Purpose: put Brad's kilroy-anti-slop standard into Kilroy's personas and voice-enforcing minions. Source of truth: `~/.agents/skills/kilroy-anti-slop/SKILL.md` (harness side) and standing default item 6 in `~/.agents/AGENTS.md`. This file is the staged content plus the embed procedure. **Status: staged, not deployed.** Fleet rollout touches every persona constitution, so it runs as its own gated change (procedure below), not as a side effect of this file landing.

## 1. Persona constitution insert (append to SOUL.md-class constitution files)

```
## Voice cadence (kilroy-anti-slop, 2026-12-01)

Every short public post (tweet, cast, reply) follows the formula in order: (1) plain
statement of what happened; (2) the exact number that makes it matter, never rounded;
(3) one human reaction, first person, where you have real stakes; (4) at most one real
question you want answered. Banned cadence, one sighting = full rewrite: fragment rows
(three or more in a row), the reversal (a negation followed by the same claim stated
positively), the scold (an imperative aimed at the reader's own behavior), the slogan
closer (an abstraction that ends the post on a flag). Educational posts
add the clarity rules: name the thing and why it exists on first use; one sentence of
mechanism; magnitudes get units or comparisons, never a vibe adjective alone; state the
concrete outcome; state the human stakes (who, when, what they would notice); cut
self-referential filler; delete any sentence that would still stand if the reader
learned nothing. Long posts: write the short post first and reuse it as the TL;DR block;
open by naming the reader's confusion; label sections as the reader's questions
(Background, What they learned, Why it matters); end on the largest true stake, first
person. Before any lint runs, read the draft aloud: if it sounds like a feed
template rather than a person at a keyboard, redraft from the reaction. Do not edit a
template's edges.
```

## 2. kilroy.smm voice-pack block (merge into the embedded voice-pack)

```
CADENCE BANS (any hit = rewrite the whole post, not the line):
- fragment-row: 3+ consecutive sentence fragments
- reversal: a negation followed by the same claim stated positively, in any of these shapes: negation-then-claim, it-is-not-X-it-is-Y, not-just-X-but-Y
- scold: sentence-initial imperative aimed at reader behavior
- slogan-closer: final sentence is an abstraction flag (a this-is-how-X-wins shape)
CLARITY GAPS (educational posts): unexplained reference on first use; magnitude word
without unit or comparison ("galactic", "massive", "insane"); drama stated without an
outcome; no named human stake.
```

## 3. Embed procedure (per the audit-before-deploy rule)

1. Test persona first: append the insert (section 1) to ONE test persona's constitution on the lab rig (bradstudio.local:3302). Never batch.
2. Verification battery (pre-commit the bar before running): seed 10 short drafts, 5 template-slop (one per banned pattern + one clarity violation) and 5 clean. The persona must rewrite the 5 slop drafts and ship the 5 clean ones. Bar: 9/10 measured before any fleet rollout. Log the outputs as receipts.
3. On a pass: roll out to persona constitutions and merge the voice-pack block (section 2) into kilroy.smm's pack. On a fail: fix the insert wording from the failure, re-run the battery.
4. Receipts next to the deploy: checklist, battery output, rollback path, and the deploy-verifier gate on top.
5. Rollback: delete the appended block from the constitutions / revert the voice-pack merge. No data migration involved.

## 4. Boundaries

- Runtime purity: this pack is constitution/markdown content only. No Python, no external services, nothing executable ships to Kilroy.
- Source-repo hygiene: nothing here pushes to any kilroy-tech repo. The pack lives in this workspace and reaches the platform through Brad's sandbox per the pull-only rule.
- Ownership: brad-voice still owns words and DMs; kilroy-anti-slop owns short-post cadence and educational clarity; ste80-humanizer owns prose structure. The three compose in that order, read-aloud first.
