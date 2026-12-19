# After Action Review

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
