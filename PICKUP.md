# ▶▶ NEXT SESSION — DO FIRST

Live worklist for `Ian-PDF-Pro`. **Replaced whole at each wrap — never appended to.**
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

## 1. CLOSED 2026-08-15 — the finding that outranked the feature work: two suites were asserted and did not exist

`docs/BUILD_PLAN.md` records Phase 1 as verified by *"an automated Node suite over
`core/pdf-ops.ts`"* and Phase 2 by *"a 26-check Node suite"*; commit `529bc62` repeats the
26-check claim.

**Neither suite is in the repo.** There is no `test` script in `package.json`, no test runner,
and no test file anywhere. They were run as throwaway scripts and never committed.

So two phases are recorded as verified by evidence nobody can re-run. That is worse than having
no tests, because the document says the work is checked. **A stale fact can be diffed against
reality; a deleted proof cannot.** Filed as `L-010` in `~/.claude/LEDGER.md`.

Pick one, and say which in the wrap:

- **Rewrite the suites and commit them.** The claims name exactly what they covered
  (reorder/rotate/delete/merge/extract over 100 pages including intrinsic-`/Rotate`
  composition; dict structure, AP streams, popup linkage, reorder-following, pdf.js parse with
  `hasAppearance=true`). That is a specification, so this is recoverable work rather than
  invention.
- **Or downgrade the claims** to "manually checked on <date>" and accept the phases as
  unverified in writing.

Doing neither leaves the repo asserting something untrue.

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

