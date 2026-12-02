# Install

## Agent harnesses (DSH, zcode, Claude Code, anything that reads SKILL.md catalogs)

1. Copy the skill into your catalog directory:

```bash
cp kilroy-anti-slop/SKILL.md ~/.agents/skills/kilroy-anti-slop/SKILL.md
```

2. Paste `integration/AGENTS-snippet.md` into your global AGENTS.md (the file every session loads). Rename "the operator" to whoever the agents write for.
3. Restart sessions so the skill catalog reloads. Verify: the skill name appears in your session's skill list.

Runs standalone. If you also run ste80-humanizer, kilroy-anti-slop goes first (read-aloud before structure lints). If you run a personal voice lint, it goes last.

## Kilroy platform

Follow `kilroy/kilroy-anti-slop-pack.md` in order. The non-negotiables:

- One test persona on a lab rig first, never a batch rollout.
- Pre-commit the verification bar before running the battery: 10 seeded drafts (5 template-slop, 5 clean), the persona must rewrite the slop and ship the clean, 9/10 measured pass.
- Receipts next to the change: battery output, checklist, rollback path (delete the inserted constitution block; no data migration).
- Rollout touches every persona constitution, so it is its own gated change with a verifier on top, not a side effect of anything else.

## Version control

Version whatever directory holds the skills, and commit on every change so the standard's own history stays auditable.

## GitHub Copilot

Run `bash install.sh --copilot <repo-dir>` from a clone of this repository (or pipe the installer and pass the flag). It writes four files into the repository's `.github/` folder: `copilot-instructions.md` (automatic on every Copilot request), `instructions/kilroy-anti-slop.instructions.md` (applies to markdown edits), `prompts/kilroy-anti-slop.prompt.md` (call it in chat with `#kilroy-anti-slop`), and `chatmodes/kilroy-anti-slop.chatmode.md` (a drafting mode in the chat picker). Commit the `.github/` folder so the team and the Copilot coding agent get the standard. Uninstall by deleting those four files.
