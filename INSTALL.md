# Install

## Agent harnesses (DSH, zcode, Claude Code, anything that reads SKILL.md catalogs)

1. Copy the skill into your catalog directory:

```bash
cp human-cadence/SKILL.md ~/.agents/skills/human-cadence/SKILL.md
```

2. Paste `integration/AGENTS-snippet.md` into your global AGENTS.md (the file every session loads). Rename "the operator" to whoever the agents write for.
3. Restart sessions so the skill catalog reloads. Verify: the skill name appears in your session's skill list.

Runs standalone. If you also run ste80-humanizer, human-cadence goes first (read-aloud before structure lints). If you run a personal voice lint, it goes last.

## Kilroy platform

Follow `kilroy/human-cadence-pack.md` in order. The non-negotiables:

- One test persona on a lab rig first, never a batch rollout.
- Pre-commit the verification bar before running the battery: 10 seeded drafts (5 template-slop, 5 clean), the persona must rewrite the slop and ship the clean, 9/10 measured pass.
- Receipts next to the change: battery output, checklist, rollback path (delete the inserted constitution block; no data migration).
- Rollout touches every persona constitution, so it is its own gated change with a verifier on top, not a side effect of anything else.

## Version control

Version whatever directory holds the skills. The origin deployment versions `~/.agents` as a private repo (github.com/clickbrain/agents-config) and commits on every change.
