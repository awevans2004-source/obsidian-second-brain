---
type: log-pointer
date: 2026-07-07
tags:
  - log
  - meta
ai-first: true
---

# Vault operations log

## For future Claude

This file is a POINTER, not the log itself. Log entries live in per-day files under `Logs/YYYY-MM-DD.md`, append-only. Never write entries into this file. To log an operation, append to today's file in `Logs/` (create it with the frontmatter below if it does not exist yet).

## Per-day file format

```markdown
---
type: log
date: YYYY-MM-DD
tags:
  - log
ai-first: true
---

**HH:MM** - action | description
```

## Entry template

`**HH:MM** - <action> | <what changed, with [[wikilinks]] to touched notes>`
