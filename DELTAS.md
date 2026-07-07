# DELTAS - this fork's customizations

This fork (awevans2004-source/obsidian-second-brain) deviates from upstream in one big way: it is set up **clone-and-boot**. The repo root doubles as the owner's Obsidian vault, so `git clone && cd <repo> && claude` boots the brain with no global install. This file records every deviation so `git merge upstream/main` stays manageable.

---

## Config decisions

- **Vault path:** the repo root itself (hooks receive `OBSIDIAN_VAULT_PATH="$CLAUDE_PROJECT_DIR"` from `.claude/settings.json`)
- **Owner / name:** awevans2004 (full name TBD - update `_CLAUDE.md` Vault Identity when known)
- **Preset used:** default (personal mode)
- **Research toolkit:** free-only for now (no API keys configured; `/research` and `/research-deep` fall back to key-less sources)
- **Open questions:** whether to enable the background agent; whether to add research API keys

## Bootstrap status

- [x] Ran `scripts/bootstrap_vault.py --path . --name awevans2004 --preset default` (2026-07-07)
- [x] Created `index.md`, `log.md`, `Logs/` per `/obsidian-init`
- [ ] Ran `scripts/setup.sh` - NOT used; this fork wires hooks per-project instead (see below)
- [ ] Background agent (`OBSIDIAN_BG_AGENT_ENABLED`) - not enabled
- [ ] obsidian-vault MCP server - not configured

## Deviations from upstream defaults

- **Repo root is the vault.** Upstream assumes a separate vault directory; here the bootstrap ran at the repo root, so vault folders (`Daily/`, `Projects/`, `Boards/`, ...) sit next to the skill source. Empty vault folders are kept in git via `.gitkeep`.
- **Root `CLAUDE.md` boots the brain.** Upstream's `CLAUDE.md` (skill development instructions) moved verbatim-plus-header to `docs/DEVELOPMENT.md`. On upstream merges, take upstream's `CLAUDE.md` changes into `docs/DEVELOPMENT.md`, keep this fork's `CLAUDE.md`.
- **Project-scoped Claude Code config is committed.** `.gitignore` un-ignores `.claude/settings.json`, `.claude/commands` (a symlink to `../commands`, so all 44 slash commands work after clone), and `.claude/hooks/`.
- **Hooks are wired per-project, not via `~/.claude`.** `.claude/settings.json` registers: SessionStart -> `hooks/load_vault_context.py` (injects `_CLAUDE.md`), PostToolUse Write|Edit -> `.claude/hooks/validate-vault-write.sh`, a wrapper that skips skill-source paths before delegating to the stock `hooks/validate-ai-first.sh` (otherwise every README/commands edit would warn).
- **`.gitignore` additions:** `_trash/`, `.obsidian/workspace*`, `.obsidian/cache` (vault runtime state).

## Personal conventions

- TBD

## Intentionally NOT using

- `install.sh` / `scripts/setup.sh` global install (the per-project `.claude/` wiring replaces it on this machine-independent setup)
- Background agent (off until explicitly enabled with both flags)

## Upgrade hygiene

- Merge upstream with `git merge upstream/main`.
- Expected conflicts: `CLAUDE.md` (keep fork version; port upstream's changes into `docs/DEVELOPMENT.md`) and `.gitignore` (keep the `.claude/` un-ignore block and vault-state ignores).
- Everything else in this fork is additive (new files only), so it should merge clean.
