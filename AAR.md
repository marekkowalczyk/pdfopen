# After Action Review

## 2026-11-24 — Initial scaffold + close

**What went well:**
- Public repo + `pdfopen` CLI shipped; bats with mock `open` cover globs/PDF-only.

**What didn't go well:**
- Live smoke used invalid PDF stubs; PDF Expert reported corruption (expected for stubs).

**What we'll do differently:**
- Live smoke only with valid PDFs (or future suite `pdfblank`).
