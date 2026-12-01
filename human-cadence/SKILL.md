---
name: human-cadence
description: |
  The post formula that keeps short public writing (posts, tweets, replies, casts)
  out of AI-slop cadence, and makes educational posts actually explain. Run it before
  any short public-facing text leaves your hands, and as the rewrite pass when text
  "sounds like AI" even after word-level lints pass.
---

# human-cadence

A draft can pass every word-level check and still read as machine writing because of its rhythm.

## The formula (in order)

1. Plain statement of what happened.
2. The exact number that makes it matter. Never round it.
3. One human reaction. First person, with stakes, where you actually have them.
4. At most one real question. One you want answered, or none.

## The bans (one sighting is enough to rewrite)

- Fragment rows: three or more fragments in a row ("Same models. Same bugs. Five harnesses."). One fragment is voice; the row is slop, and the formula never licenses dropping a number, name, link or qualifier.
- The reversal: "X didn't fail. Y did." / "It's not X, it's Y."
- The scold: an imperative aimed at the reader's behavior ("Stop blaming the model.").
- The slogan closer: an abstraction ending the post on a flag ("This is how open wins.").

## Read-aloud gate

Read the draft aloud. If it sounds like a feed template rather than a person at a keyboard, redraft from the reaction, and do not edit the template's edges. Proofread, then run the word-level lints; typos are cadence poison.

## Clarity (educational posts)

1. Name the thing and why it exists, on first use. No unexplained references, however famous.
2. One sentence of mechanism: how it works, or why nothing happens yet.
3. Magnitudes get units or comparisons. A vibe adjective alone ("galactic", "massive") is banned.
4. State the concrete outcome (published, deployed, standards changed), not the drama.
5. State the human stakes: who is affected, when, what they would notice.
6. Cut self-referential filler. The characters belong to the reader's understanding.
7. Hype test: delete any sentence that would still stand if the reader learned nothing.

## Long form (X long posts, blogs)

Write the short post first, then reuse it: the short post is the TL;DR block of the long one. Open by naming the reader's state when the topic is confusing ("Are you confused about X? Here's an explanation."). That audience call is allowed when it names a real confusion; the hollow version ("For anyone who...") stays out. Structure the long form as labeled mini-sections, each answering one reader question in reading order: Background, What the researchers actually learned, Why it matters. A vivid sourced quote can be the section hook. End on the largest true stake, in first person.

Origin: Brad's orders, 2026-12-01: the digest-posts slop verdict (lesson #562, the formula and bans), the tweet-autopsy verdict (the clarity rules), and Brad's own long-post rewrite (the long-form section). Shape set by ponytail review (ponytail-cadence/review.md): the template-question and audience-call bans were cut, the process folded into the read-aloud gate, and the fidelity clause folded into the fragment-row ban.
