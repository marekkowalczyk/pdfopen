# pdfopen

Opens PDF files in PDF Expert on macOS via `open -a "PDF Expert"`.

## What it does

- Accepts one or more PDF paths or glob patterns; `.` / `--all` / `-a` opens all `*.pdf` / `*.PDF` in the current directory (non-recursive)
- Expands quoted globs, including `**` (via vendored `lib/pdftools-globs.sh`)
- PDF-only: skips non-`.pdf`/`.PDF` paths with a warning
- One `open` invocation for all resolved files
- Silent on success; `-v` reports each file; `-q` wins

## Structure

Single bash script: `pdfopen`. Shared path logic in `lib/pdftools-globs.sh` (vendored from pdftools).

Tests: `tests/pdfopen.bats` with a mock `open` on `PATH`. Set `PDFOPEN_SKIP_APP_CHECK=1` in tests to skip the Applications-folder check.

## Dependencies

- macOS `open`
- PDF Expert.app

## Design decisions

- **PDF Expert only** — not a general opener; predictable as a PDF suite tool.
- **PDF extension gate** — never opens `.txt` etc., even when given explicitly.
- Follows the Rule of Silence. Errors prefixed `pdfopen:`.

## Suite

`pdfopen` is part of the [pdftools](https://github.com/marekkowalczyk/pdftools) suite. Cross-tool conventions live in [pdftools/CONVENTIONS.md](https://github.com/marekkowalczyk/pdftools/blob/master/CONVENTIONS.md). **Read it in full before touching any CLI flags or adding features.**
