# ▶▶ NEXT SESSION — DO FIRST

Live worklist for `Ian-PDF-Pro`. **Edited one item at a time — never appended to.**
Superseded content moves to `docs/session-log.md` (which does not exist yet — create it at the
first wrap that has narrative to move).

First written 2026-08-08. Until then this repo had **no durable worklist at all**: its real
state lived as prose inside `CLAUDE.md`'s Status paragraph and `docs/BUILD_PLAN.md`'s phase
gates, and reached the next session only if the operator retyped it.

## Read order

1. **This file** — the live worklist.
2. **`CLAUDE.md`** — the durable contract. The PATH block and the ten constraints are the parts
   that bite; four of them are things a session gets wrong by default.
3. **`docs/BUILD_PLAN.md`** — scope, the feature→library→license table, seven phases each with a
   written acceptance gate, and five ranked risks.

## 3. Unstarted, and already specified

**First, the 11 Dependabot alerts (his pick, 2026-12-05).** The repo is public: 1 high in runtime
scope (`pdfjs-dist`) and 4 high in development scope. Update the packages, run the suites, and push.
Count: `gh api --paginate 'repos/AceP2317/ian-pdf-pro/dependabot/alerts?state=open' --jq '.[].number' | wc -l`.

`BUILD_PLAN.md` phases 3-6, each with its acceptance gate written: **Phase 3** fill & sign ·
**Phase 4** OCR & convert · **Phase 5** the premium tier (encrypt, watermark, compress, compare,
metadata, redaction) · **Phase 6** distribution. This is a written forward plan, not a backlog to
invent — work it in order.

`docs/DISTRIBUTION.md` and `src/workers/` are referenced by `BUILD_PLAN.md` and do not exist
yet. Both are Phase 4-6 deliverables, so that is expected, not broken.

