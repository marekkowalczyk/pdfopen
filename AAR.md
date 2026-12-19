# After Action Review

## 2026-12-19 — v1.0.1 release

**What went well:**
- Helper-only Phase 2 merged, `VERSION` bumped to `1.0.1`, tagged, and pinned in `pdftools` `v1.1.5`. bats 19 (1 skip).

**What didn't go well:**
- Helper-only repos are easy to leave unpublished after a suite sync.

**What we'll do differently:**
- After a helper sync, merge, patch-bump, and pin helper-only tools in the same BOM sitting as the behavior tools.

---

## 2026-12-18 — Vendored glob helper sync

**What went well:**
- Helper-only change; existing bats 19 (1 skip) stayed green.

**What didn't go well:**
- Easy to forget helper-only repos when committing a suite-wide `lib/pdftools-globs.sh` change.

**What we'll do differently:**
- After editing the canonical helper in `pdftools`, sync and commit all 8 bash tools in the same sitting, including helper-only repos (`pdfopen`, `pdfsecret`).

---

## 2026-11-24 — Initial scaffold + close

**What went well:**
- Public repo + `pdfopen` CLI shipped; bats with mock `open` cover globs/PDF-only.

**What didn't go well:**
- Live smoke used invalid PDF stubs; PDF Expert reported corruption (expected for stubs).

**What we'll do differently:**
- Live smoke only with valid PDFs (or future suite `pdfblank`).
