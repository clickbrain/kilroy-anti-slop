# kilroy-anti-slop

Agent-written posts pass every word-level lint and still read as AI slop. The missing check is cadence: the rhythm of fragments, reversals, scolds, and slogans that word-level tools do not score. This repository holds one skill that closes that gap, an installer that sets it up in one command, and a setup walkthrough for the optional upgrades.

## The standard

The skill teaches an agent to write public posts in four moves. The post states plainly what happened. It gives the exact number that makes it matter, never rounded. It adds one human reaction in the first person, where real stakes exist. It asks at most one real question, and only when the author wants the answer.

The skill then enforces eight bans, and one sighting means the post gets rewritten rather than edited. The bans cover fragment rows, reversals, scolds, slogan closers, restated aphorisms, reveal openings, absolute claims, and metaphors standing in for measured claims.

Three gates hold it in place. The author reads the draft aloud before any lint runs and redrafts from the reaction if it sounds like a feed template. Long posts get a second reader, because the author cannot judge their own cadence. An advisory linter in `tools/` flags candidate shapes for that read.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/clickbrain/kilroy-anti-slop/main/install.sh | bash
```

The script detects your agent skill catalogs (`~/.agents/skills`, `~/.claude/skills`) and installs into each one, appends a marked, idempotent snippet block to your instructions file, and verifies the copies when it finishes. Restart agent sessions so the catalog reloads. `uninstall.sh` reverses everything the installer touched. Custom targets and manual steps live in INSTALL.md.

## Set it up

The skill works standalone the moment it installs, and no configuration is required. SETUP.md walks through the optional upgrades with copy-paste prompts: a structure pass with the ste80-humanizer skill, and a personal voice lint that an agent builds from your own past posts. Run the walkthrough once and the full chain applies to every post afterward.

## Where it is tested

`evaluation/PROTOCOL.md` pre-registers the test for the claims this standard makes: blind human raters compare chain-produced drafts against unassisted drafts on the same topics, with adoption bars set before the run. Results are pending. The honest current state is one human operator's verdicts across one working day, plus the worked pairs in `examples.md`. Engagement claims stay out of scope until a live same-audience test exists.

## Other harnesses

| Harness | Skill install target | Binding snippet target |
|---|---|---|
| DeepSeek Harness / zcode | `~/.agents/skills/` | `~/.agents/AGENTS.md` |
| Claude Code | `~/.claude/skills/` | `~/.claude/CLAUDE.md` |
| Codex-style agents | copy the skill next to the repo's `AGENTS.md` | append the snippet to that `AGENTS.md` |
| GitHub Copilot | `install.sh --copilot <repo-dir>` (writes into `.github/`) | `copilot-instructions.md` is automatic; the snippet is optional |
| Any agent framework | paste the skill's text into the system instructions | same |

The installer auto-detects the first two layouts and honors `KILROY_ANTI_SLOP_SKILLS_DIR` and `KILROY_ANTI_SLOP_AGENTS_FILE` overrides.

## GitHub Copilot

From inside any repository, run:

```bash
bash install.sh --copilot .
```

That writes four files into the repository's `.github/` folder, and Copilot picks each of them up differently:

- `.github/copilot-instructions.md` loads automatically into every Copilot Chat request in that repository, so the standard applies without you calling anything.
- `.github/instructions/kilroy-anti-slop.instructions.md` applies the standard whenever Copilot edits markdown files (scoped by its `applyTo` glob).
- `.github/prompts/kilroy-anti-slop.prompt.md` is the way you call it explicitly: in VS Code Copilot Chat, type `#kilroy-anti-slop` to attach the rewrite prompt to your message, or run it from the prompt-file picker. It rewrites the current file or selection under the standard.
- `.github/chatmodes/kilroy-anti-slop.chatmode.md` adds a kilroy-anti-slop mode to the chat mode picker, for drafting posts from scratch in that mode.

Commit the `.github/` folder: then everyone on the team gets the standard, and GitHub's Copilot coding agent applies it to the markdown it writes in pull requests. For the coding agent you can also add the AGENTS snippet from `integration/AGENTS-snippet.md` to the repository's `AGENTS.md`.

## How to use it and call it, per surface

- **Agent harnesses (DSH, zcode, Claude Code):** installed as a catalog skill. Call it by name ("run kilroy-anti-slop on this post") or rely on the AGENTS.md snippet, which binds it to every public post automatically.
- **GitHub Copilot Chat:** automatic via `copilot-instructions.md`; explicit via the `#kilroy-anti-slop` prompt file; or switch to the kilroy-anti-slop chat mode.
- **Copilot coding agent (github.com):** add the AGENTS snippet to the repository's `AGENTS.md`; the agent applies the standard to markdown it writes in pull requests.
- **Any other agent:** paste `kilroy-anti-slop/SKILL.md` into the agent's instructions, then use the linter: `tools/cadence_lint.sh draft.md` flags candidate violations for review.

## In this folder

- `kilroy-anti-slop/SKILL.md`: the skill, self-contained, with catalog frontmatter.
- `SETUP.md`: the walkthrough and the copy-paste setup prompts.
- `integration/AGENTS-snippet.md`: the block that binds the chain in a global AGENTS.md.
- `copilot/copilot-instructions.md` + `copilot/instructions/` + `copilot/prompts/` + `copilot/chatmodes/`: the GitHub Copilot integration files, installed by `install.sh --copilot`.
- `kilroy/kilroy-anti-slop-pack.md`: a persona constitution insert, a voice-enforcer pattern block, and a gated rollout battery for the Kilroy platform.
- `tools/cadence_lint.sh`: advisory linter that flags candidate ban shapes in a draft.
- `evaluation/PROTOCOL.md`: the pre-registered test for the standard's claims.
- `uninstall.sh`: reverses everything the installer touched.
- `examples.md`: before and after pairs from real failures, with a worked long post.
- `INSTALL.md`: manual steps, custom targets, and the Kilroy rollout procedure.

## Where this came from

Every rule here traces to a real post that passed word-level lints and was rejected by a human reader on cadence, clarity, or delivery grounds. The before and after pairs live in `examples.md`. First release: 2026-12-01.
