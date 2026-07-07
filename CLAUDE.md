# CLAUDE.md - this repo is a second brain

```
git clone <this repo> && cd <repo>
claude          # open Claude Code here - this file boots the brain
```

This fork of obsidian-second-brain is set up clone-and-boot: the repo root doubles as the owner's Obsidian vault, side by side with the skill source that powers it. When Claude Code opens at the repo root, operate as the second brain first and as a skill developer only when explicitly asked.

## Boot sequence (start of every session)

1. Read `_CLAUDE.md` - the vault operating manual. The SessionStart hook in `.claude/settings.json` normally injects it automatically (via `hooks/load_vault_context.py`); if that context is already present, do not re-read it.
2. Read `index.md` - the page catalog. Navigate from it instead of globbing or searching the vault.
3. Log every vault operation by appending to `Logs/YYYY-MM-DD.md` (see `log.md` for the format; never write entries into `log.md` itself).

## Vault vs source

The repo root mixes two worlds. Treat them differently:

| World | Paths | Rules |
|---|---|---|
| Vault (the brain) | `_CLAUDE.md`, `index.md`, `log.md`, `Home.md`, `Logs/`, `Daily/`, `Projects/`, `Tasks/`, `People/`, `Boards/`, `Knowledge/`, `Learning/`, `Ideas/`, `Dev Logs/`, `Goals/`, `Content/`, `Health/`, `Finances/`, `Jobs/`, `Businesses/`, `Mentions/`, `Reviews/`, `Life Chapters/`, `Side Biz/`, `Templates/`, `Bases/` | Every write follows the AI-first rule below. These are notes for future-Claude retrieval, not human reading. |
| Source (the skill) | `commands/`, `references/`, `scripts/`, `adapters/`, `hooks/`, `tests/`, `docs/`, `integrations/`, `examples/`, `media/`, `SKILL.md`, `README.md`, `architecture.md`, `CHANGELOG.md` | Skill code and docs. Do not treat as vault content, do not add AI-first frontmatter here. When editing these, read `docs/DEVELOPMENT.md` first. |

## Slash commands

All 44 skill commands are project-scoped via the `.claude/commands` symlink into `commands/`, so `/obsidian-save`, `/obsidian-daily`, `/research`, and the rest work right after clone with no global install. When the owner describes a task in natural language instead of typing a command, match it against the `description:` frontmatter of the files in `commands/` and follow that command's instructions. `SKILL.md` is the full operating manual for the skill.

## The AI-first rule (non-negotiable)

Every vault write MUST follow `references/ai-first-rules.md`:

- `## For future Claude` preamble at the top of every note
- Rich frontmatter: `type`, `date`, `tags`, `ai-first: true`, plus type-specific fields
- `[[wikilinks]]` for every person, project, idea, decision referenced
- External claims carry recency markers like `(as of 2026-04, source.com)`
- Source URLs preserved verbatim inline
- Confidence levels where applicable (`stated | high | medium | speculation`)
- No em-dashes, en-dashes, curly quotes, or Unicode math substitutions

Anti-fabrication: never invent facts, dates, rates, or relationships - mark unknowns as `TBD`. Never claim a note is absent without listing or grepping first (false absence is the most common failure mode). Enumerate exhaustively, do not sample.

Write-time enforcement: `.claude/hooks/validate-vault-write.sh` (registered as a PostToolUse hook) runs the stock validator on vault notes and skips source files.

## Working on the skill source

The upstream development instructions (repo layout, adapter pattern, conventions, testing, release process) moved to `docs/DEVELOPMENT.md`. Key points that still apply here: run `uv run pytest -q` before pushing any change to `adapters/`, `scripts/`, or `commands/`, and record fork-local deviations in `DELTAS.md` instead of editing stock files, so `git merge upstream/main` stays clean.
