# pdfopen

Open PDF files in [PDF Expert](https://pdfexpert.com/) on macOS.

## Usage

```bash
pdfopen report.pdf                 # open one file
pdfopen a.pdf b.pdf                # open several in one session
pdfopen '*.pdf'                    # expand a quoted glob
pdfopen 'docs/**/*.pdf'            # recursive glob
pdfopen .                          # all *.pdf / *.PDF in the current directory
pdfopen -a                         # same
pdfopen -v report.pdf              # verbose: report each file as it's opened
pdfopen -- -oddly-named.pdf        # filenames starting with -
```

Only paths ending in `.pdf` or `.PDF` are opened. Other extensions are skipped with a warning. `pdfopen` is silent on success by default (the Rule of Silence) — pass `-v` to see which files were opened.

## Options

| Flag | Long form | Description |
|------|-----------|-------------|
| `.` or `-a` | `--all` | Open all `*.pdf` / `*.PDF` in current directory |
| `-v` | `--verbose` | Report each file as it's opened (default: silent on success) |
| `-q` | `--quiet` | Suppress all non-error output, overriding `-v` |
| `-V` | `--version` | Print version and PDF Expert availability, then exit |
| `-h` | `--help` | Print help and exit |
| `--` | | End of options; treat remaining args as filenames |

## Installation

```bash
git clone https://github.com/marekkowalczyk/pdfopen.git
cd pdfopen
make install
```

`make install` symlinks `pdfopen` into `$PREFIX/bin` (default `PREFIX=/usr/local`). Or install the full [pdftools](https://github.com/marekkowalczyk/pdftools) suite.

## Requirements

- macOS (`open`)
- [PDF Expert](https://pdfexpert.com/)
- bash

## Development

```bash
make hooks   # install the pre-commit hook
make test    # run the bats suite (mock open)
```

## License

[MIT](LICENSE)
