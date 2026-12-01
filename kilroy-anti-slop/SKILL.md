---
name: kilroy-anti-slop
description: |
  The post formula that keeps short public writing (posts, tweets, replies, casts)
  out of AI-slop cadence, and makes educational posts actually explain. Run it before
  any short public-facing text leaves your hands, and as the rewrite pass when text
  "sounds like AI" even after word-level lints pass.
---

# kilroy-anti-slop

A draft can pass every word-level check and still read as machine writing because of its rhythm.

## The formula (in order)

1. Plain statement of what happened.
2. The exact number that makes it matter. Never round it.
3. One human reaction. First person, with stakes, where you actually have them.
4. At most one real question. One you want answered, or none.

## The bans (one sighting is enough to rewrite)

- Fragment rows: three or more fragments in a row ("Same models. Same bugs. Five harnesses."). One fragment is voice; the row is slop, and the formula never licenses dropping a number, name, link or qualifier.
- The reversal: "X didn't fail. Y did." / "It's not X, it's Y." / "X, not Y." / "The trick was not X."
- The scold: an imperative aimed at the reader's behavior ("Stop blaming the model.").
- The slogan closer: an abstraction ending the post on a flag ("This is how open wins."), including the aphorism-shaped sentence inside a section ("Rewarding what changed beat rewarding what was said.").
- The restated aphorism: the same contrast appearing in more than one shape per post ("changed, not said" / "changed beat said" / "instead of calls"). State the central contrast once, in the TL;DR. Later sections apply it; they never restate it.
- The reveal: "The trick was...", "The real story is...", "Here's the thing..." openings that stage a discovery the reader should have been given directly.
- The absolute: "the only X that cannot Y", "nothing will ever..." stated as fact, unless the source itself claims the absolute.
- Metaphor as argument: "lever", "beat scale", "unlock". Replace with the measured claim.

## Read-aloud gate

Read the draft aloud. If it sounds like a feed template rather than a person at a keyboard, redraft from the reaction, and do not edit the template's edges. Proofread, then run the word-level lints; typos are cadence poison.

## Second read

Long posts get a fresh-eyes pass against the bans by a second agent or reviewer before sending. The author of the prose cannot be the only judge of its cadence; self-checks do not count as the gate.

## Clarity (educational posts)

1. Name the thing and why it exists, on first use. No unexplained references, however famous.
2. One sentence of mechanism: how it works, or why nothing happens yet.
3. Magnitudes get units or comparisons. A vibe adjective alone ("galactic", "massive") is banned.
4. State the concrete outcome (published, deployed, standards changed), not the drama.
5. State the human stakes: who is affected, when, what they would notice.
6. Cut self-referential filler. The characters belong to the reader's understanding.
7. Hype test: delete any sentence that would still stand if the reader learned nothing.

## Before sending (the checklist)

1. Both questions answered: what was learned, and what changes for a normal person?
2. Every number exact and sourced.
3. One idea per sentence; no fragment rows.
4. Read-aloud passed; proofread.
5. Fits the platform limit with the link counted.

## When the operator rewrites you

Diff your draft against the rewrite and name the move. If the move is new, add it to this skill in the same session it appears. Operator rewrites are the training data; the v1-to-v3 sequence that built this skill is the proof.

## Long form (X long posts, blogs)

Write the short post first, then reuse it: the short post is the TL;DR block of the long one. Open by naming the reader's state when the topic is confusing ("Are you confused about X? Here's an explanation."). That audience call is allowed when it names a real confusion; the hollow version ("For anyone who...", "For anyone building...") stays out. Structure the long form as labeled mini-sections, each answering one reader question in reading order: Background, What the researchers actually learned, Why it matters. A vivid sourced quote can be the section hook. End on the largest true stake, in first person. Information budget: every labeled section carries at least one fact absent from every earlier section, and the central contrast appears exactly once, in the TL;DR.

## Configuration

The skill works standalone after install; no configuration is required. Optional upgrades (a structure pass with ste80-humanizer, a personal voice lint built from past posts) and their copy-paste setup prompts live in the repository's SETUP.md.

Origin: Brad's orders, 2026-12-01: the digest-posts slop verdict (lesson #562, the formula and bans), the tweet-autopsy verdict (the clarity rules), and Brad's own long-post rewrite (the long-form section). Shape set by ponytail review (ponytail-cadence/review.md): the template-question and audience-call bans were cut, the process folded into the read-aloud gate, and the fidelity clause folded into the fragment-row ban.
