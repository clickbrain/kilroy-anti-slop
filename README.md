# kilroy-anti-slop

Agents write public posts that pass every word-level lint and still read as AI slop. The cause is cadence, and no word-level lint scores cadence. This repo holds the cadence standard that does: a formula, a ban list, a read-aloud gate, and an install that takes one command.

## The standard, shown not described

The formula, in order:

1. Plain statement of what happened.
2. The exact number that makes it matter. Never round it.
3. One human reaction. First person, with stakes, where you actually have them.
4. At most one real question. One you want answered, or none.

The bans. One sighting is enough to rewrite the whole post:

- Fragment rows: three or more sentence fragments in a row.
- The reversal: a negation followed by the same claim stated positively.
- The scold: an imperative aimed at the reader's own behavior.
- The slogan closer: an abstraction that ends the post on a flag, including aphorism-shaped sentences inside sections.
- The restated aphorism: the same contrast restated in a different shape later in the post. It belongs once, in the summary.
- The reveal: an opening that stages a discovery instead of stating the point.
- The absolute: a total claim stated as fact, unless the source itself makes the total claim.
- Metaphor as argument: a figure of speech standing where the measured claim should be.

The gates: read the draft aloud before any lint runs; run the pre-send checklist; give long posts a second reader, because the author of the prose cannot be the only judge of its cadence. When the operator rewrites an agent's post, the agent diffs the rewrite and folds any new move into the skill the same day.

## Install (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/clickbrain/kilroy-anti-slop/main/install.sh | bash
```

The script detects your agent skill catalogs (`~/.agents/skills`, `~/.claude/skills`) and installs into each one, appends a marked, idempotent snippet block to your instructions file, and verifies the copies on completion. Restart agent sessions so the catalog reloads. For agents working inside a repo: clone this repository, read this README, run `install.sh`, restart, then verify the skill appears in the session's skill list. Custom targets and manual steps: see INSTALL.md. `uninstall.sh` reverses everything the installer touched.

## Testing the claims

The claims this standard makes are pre-registered for testing in `evaluation/PROTOCOL.md`: blind human raters compare chain-produced drafts against unassisted drafts on the same topics, with adoption bars set before the run. Status: protocol registered, results pending. Honest current state: the evidence is one human operator's verdicts across one working day plus the worked pairs in `examples.md`. There is no engagement claim; engagement is confounded and stays out of scope until a live same-audience A/B exists.

An advisory linter ships in `tools/cadence_lint.sh`: it flags candidate ban shapes in any draft for a human or second-agent read. It is a candidate-finder, not a judge.

## Other harnesses

| Harness | Skill install target | Binding snippet target |
|---|---|---|
| DeepSeek Harness / zcode | `~/.agents/skills/` | `~/.agents/AGENTS.md` |
| Claude Code | `~/.claude/skills/` | `~/.claude/CLAUDE.md` |
| Codex-style agents | copy `kilroy-anti-slop/SKILL.md` next to the repo's `AGENTS.md` | append the snippet to that `AGENTS.md` |
| Any agent framework | paste the skill's text into the system instructions | same |

The installer auto-detects the first two layouts and honors `KILROY_ANTI_SLOP_SKILLS_DIR` and `KILROY_ANTI_SLOP_AGENTS_FILE` overrides. Harnesses that do not read AGENTS.md can still apply the whole standard by pasting the skill into the agent's instructions.

## How the chain fits together

1. **kilroy-anti-slop (bundled here).** The formula, eight pattern bans, read-aloud gate, pre-send checklist, second-read gate for long posts, clarity rules for educational posts, and the long-post structure. Runs first, before any word-level lint.
2. **ste80-humanizer (external, MIT).** AI-tell removal and sentence structure. Not bundled; install from upstream so it keeps evolving.
3. **A personal voice lint (optional).** In the origin deployment this is a corpus-based voice checker. Personal voice is not a general standard, so it is not bundled.
4. **The verified-delivery gate.** Every deliverable message ends with a claim, evidence, status table. UNVERIFIED rows name what would settle them.

## In this folder

- `kilroy-anti-slop/SKILL.md`: the skill, self-contained, with catalog frontmatter.
- `integration/AGENTS-snippet.md`: the block to paste into a global AGENTS.md so the chain binds every agent.
- `kilroy/kilroy-anti-slop-pack.md`: a persona constitution insert, a voice-enforcer pattern block, and a gated rollout battery for the Kilroy platform.
- `tools/cadence_lint.sh`: advisory linter that flags candidate ban shapes in a draft.
- `evaluation/PROTOCOL.md`: the pre-registered test for the standard's claims.
- `uninstall.sh`: reverses everything the installer touched.
- `examples.md`: before and after pairs from real failures, with a worked long post.
- `INSTALL.md`: manual steps, custom targets, and the Kilroy rollout procedure.

## Where this came from

Every rule here traces to a real post that passed other lints and was rejected by a human reader on cadence, clarity, or delivery grounds. The before/after pairs and the worked example are in `examples.md`. First release: 2026-12-01.
