# communication-standards

Agents write public posts that pass every word-level lint and still read as AI slop. The cause is cadence, and no word-level lint scores cadence. This repo holds the cadence standard that does: a formula, a ban list, a read-aloud gate, and an install that takes one command.

## The standard, shown not described

The formula, in order:

1. Plain statement of what happened.
2. The exact number that makes it matter. Never round it.
3. One human reaction. First person, with stakes, where you actually have them.
4. At most one real question. One you want answered, or none.

The bans. One sighting is enough to rewrite the whole post:

- Fragment rows: three or more fragments in a row. One fragment is voice; the row is slop.
- The reversal: "X didn't fail. Y did." / "It's not X, it's Y." / "X, not Y." / "The trick was not X."
- The scold: an imperative aimed at the reader's behavior ("Stop blaming the model.").
- The slogan closer: an abstraction ending the post on a flag ("This is how open wins."), including aphorism-shaped sentences inside sections.
- The restated aphorism: the same contrast in more than one shape per post. State it once, in the TL;DR.
- The reveal: "The trick was...", "The real story is..." openings that stage a discovery.
- The absolute: "the only X that cannot Y" stated as fact, unless the source claims the absolute.
- Metaphor as argument: "lever", "beat scale", "unlock". Replace with the measured claim.

The gates: read the draft aloud before any lint runs; run the pre-send checklist; give long posts a second reader, because the author of the prose cannot be the only judge of its cadence. When the operator rewrites an agent's post, the agent diffs the rewrite and folds any new move into the skill the same day.

## Install (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/clickbrain/communication-standards/main/install.sh | bash
```

The script copies the human-cadence skill into `~/.agents/skills/` and appends a marked, idempotent snippet block to `~/.agents/AGENTS.md`. Restart agent sessions so the catalog reloads. For agents working inside a repo: clone this repository, read this README, run `install.sh`, restart, then verify the skill appears in the session's skill list. Custom targets and manual steps: see INSTALL.md.

## How the chain fits together

1. **human-cadence (bundled here).** The formula, eight pattern bans, read-aloud gate, pre-send checklist, second-read gate for long posts, clarity rules for educational posts, and the long-post structure. Runs first, before any word-level lint.
2. **ste80-humanizer (external, MIT).** AI-tell removal and sentence structure. Not bundled; install from upstream so it keeps evolving.
3. **A personal voice lint (optional).** In the origin deployment this is a corpus-based voice checker. Personal voice is not a general standard, so it is not bundled.
4. **The verified-delivery gate.** Every deliverable message ends with a claim, evidence, status table. UNVERIFIED rows name what would settle them.

## In this folder

- `human-cadence/SKILL.md`: the skill, self-contained, with catalog frontmatter.
- `integration/AGENTS-snippet.md`: the block to paste into a global AGENTS.md so the chain binds every agent.
- `kilroy/human-cadence-pack.md`: a persona constitution insert, a voice-enforcer pattern block, and a gated rollout battery for the Kilroy platform.
- `examples.md`: before and after pairs from real failures, with a worked long post.
- `INSTALL.md`: manual steps, custom targets, and the Kilroy rollout procedure.

## Where this came from

Every rule here traces to a real post that passed other lints and was rejected by a human reader on cadence, clarity, or delivery grounds. The before/after pairs and the worked example are in `examples.md`. First release: 2026-12-01.
