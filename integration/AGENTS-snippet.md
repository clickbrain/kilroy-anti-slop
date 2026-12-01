# AGENTS.md snippet (paste into your global AGENTS.md)

```markdown
## Communication standards (kilroy-anti-slop)

- Run the `kilroy-anti-slop` skill (formula, four cadence bans, read-aloud gate, clarity rules, long form) before any post, tweet, reply, cast or long post leaves an agent's hands on the operator's behalf. Its read-aloud gate runs before the word-level lints; lint-clean is not voice-clean.
- The formula, in order: (1) plain statement of what happened; (2) the exact number that makes it matter, never rounded; (3) one human reaction, first person, where there are real stakes; (4) at most one real question, one the author wants answered, or none.
- Banned cadence, one sighting means a full redraft: fragment rows (three or more sentence fragments in a row), the reversal (a negation followed by the same claim stated positively), the scold (an imperative aimed at the reader's own behavior), the slogan closer (an abstraction that ends the post on a flag), the restated aphorism (the same contrast appearing again in a second shape), the reveal (an opening that stages a discovery), the absolute (a total claim stated as fact), and metaphor used in place of a measured claim. Shape definitions live in the skill.
- Educational posts must clear the clarity rules: name the thing and why it exists on first use; one sentence of mechanism; magnitudes get units or comparisons, never a vibe adjective alone; state the concrete outcome; state the human stakes (who, when, what they would notice); cut self-referential filler; delete any sentence that would still stand if the reader learned nothing.
- Long posts: the short post is the TL;DR block. Open by naming the reader's confusion. Label sections as the reader's questions (Background, What they actually learned, Why it matters). End on the largest true stake, first person.
- Every deliverable message to the operator ends with a **Verified for the operator** block: a `| claim | evidence | status |` table, statuses VERIFIED / INFERRED / UNVERIFIED; UNVERIFIED rows name what would settle them.
```

Adaptation notes:

- "the operator" is whoever the agents write for. The origin deployment uses Brad and the block says **Verified for Brad**.
- The verification-gate line assumes you have evidence-checking scripts (`gate.py` / `verify_claims.py` ship with the analytical-forcing skill). Without them, keep the table requirement; the status vocabulary and the "what would settle it" rule carry the discipline.
- The skill file is the source of truth for the formula and bans. If this snippet and the skill disagree, fix the snippet to match the skill.
