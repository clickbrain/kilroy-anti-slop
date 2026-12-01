# communication-standards

The writing standard chain for agents that publish text on someone's behalf. Born 2026-12-01 from a real failure: five posts passed a word-level voice linter and the owner still called them AI slop. The root cause was cadence, and no word-level lint scores cadence. Two more verdicts the same day added educational-clarity rules and a long-post structure. Everything here is measured against those failures.

## Install (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/clickbrain/communication-standards/main/install.sh | bash
```

What it does: copies the human-cadence skill into `~/.agents/skills/` and appends the binding snippet to `~/.agents/AGENTS.md` (idempotent, marked block, safe to run twice). Restart agent sessions so the catalog reloads. For agents: clone the repo, read README, run `install.sh`, restart, verify the skill appears in your list. Manual install and targets: see INSTALL.md.

## The chain, in order

1. **human-cadence (bundled here).** The formula (what happened, the exact number, one human reaction, at most one real question), the four cadence bans (fragment rows, reversal, scold, slogan closer), the read-aloud gate, the clarity rules, and the long-post structure. Runs FIRST, before any word-level lint.
2. **ste80-humanizer (external dependency, MIT).** AI-tell removal and sentence structure. Not bundled; install from upstream so it keeps evolving.
3. **Word-level voice lint (optional, personal).** In the origin deployment this is brad-voice with its corpus. It is personal voice, not a general standard, so it is not bundled.
4. **The verified-delivery gate.** Every deliverable message ends with a claim / evidence / status table. UNVERIFIED rows name what would settle them.

## What is in this folder

- `human-cadence/SKILL.md`: the core skill, self-contained, with `name:`/`description:` frontmatter for skill catalogs.
- `integration/AGENTS-snippet.md`: paste into your global AGENTS.md to make the chain binding on every agent.
- `kilroy/human-cadence-pack.md`: persona constitution insert, voice-enforcer pattern block, and the gated rollout battery for the Kilroy platform.
- `examples.md`: before/after pairs from the real failure, plus the owner's own long post as the worked example.
- `INSTALL.md`: setup for agent harnesses and for Kilroy.

## Provenance

Failure record: lessons #561 and #562 in the Analytical workspace (delivery-surface failure; cadence-template failure). Design gates passed: ponytail review (11 lines cut from the first draft) and spec audit (DRIFT: none, ten checks) on 2026-12-01.
