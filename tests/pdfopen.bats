#!/usr/bin/env bats

SCRIPT="$BATS_TEST_DIRNAME/../pdfopen"

make_pdf() {
    local name="${1:-test.pdf}"
    mkdir -p "$(dirname "$name")"
    printf '%%PDF-1.4\ntest\n' > "$name"
}

install_mock_open() {
    mkdir -p "$BATS_TEST_TMPDIR/bin"
    cat > "$BATS_TEST_TMPDIR/bin/open" <<'EOF'
#!/usr/bin/env bash
echo "OPEN $*" >> "$MOCK_OPEN_LOG"
if [[ "${MOCK_OPEN_FAIL:-}" == "1" ]]; then
    exit 1
fi
exit 0
EOF
    chmod +x "$BATS_TEST_TMPDIR/bin/open"
    export PATH="$BATS_TEST_TMPDIR/bin:$PATH"
    export MOCK_OPEN_LOG="$BATS_TEST_TMPDIR/open.log"
    : > "$MOCK_OPEN_LOG"
    export PDFOPEN_SKIP_APP_CHECK=1
}

setup() {
    cd "$BATS_TEST_TMPDIR"
    install_mock_open
}

@test "--help exits 0" {
    run "$SCRIPT" --help
    [[ "$status" -eq 0 ]]
    [[ "$output" == *"Usage:"* ]]
}

@test "--version prints name and version" {
    run "$SCRIPT" --version
    [[ "$status" -eq 0 ]]
    [[ "$output" == *"pdfopen 1.0.0"* ]]
}

@test "-V is alias for --version" {
    run "$SCRIPT" -V
    [[ "$status" -eq 0 ]]
    [[ "$output" == *"pdfopen 1.0.0"* ]]
}

@test "opens a single PDF" {
    make_pdf a.pdf
    run "$SCRIPT" a.pdf
    [[ "$status" -eq 0 ]]
    [[ "$(cat "$MOCK_OPEN_LOG")" == *"OPEN -a PDF Expert -- a.pdf"* ]]
}

@test "opens multiple PDFs in one open call" {
    make_pdf a.pdf
    make_pdf b.pdf
    run "$SCRIPT" a.pdf b.pdf
    [[ "$status" -eq 0 ]]
    [[ "$(cat "$MOCK_OPEN_LOG")" == *"a.pdf b.pdf"* ]]
}

@test "--all opens cwd PDFs" {
    make_pdf a.pdf
    make_pdf b.pdf
    echo x > c.txt
    run "$SCRIPT" --all
    [[ "$status" -eq 0 ]]
    log="$(cat "$MOCK_OPEN_LOG")"
    [[ "$log" == *"a.pdf"* ]]
    [[ "$log" == *"b.pdf"* ]]
}

@test "dot is equivalent to --all" {
    make_pdf a.pdf
    run "$SCRIPT" .
    [[ "$status" -eq 0 ]]
    [[ "$(cat "$MOCK_OPEN_LOG")" == *"a.pdf"* ]]
}

@test "expands quoted *.pdf" {
    make_pdf a.pdf
    make_pdf b.pdf
    run "$SCRIPT" '*.pdf'
    [[ "$status" -eq 0 ]]
    log="$(cat "$MOCK_OPEN_LOG")"
    [[ "$log" == *"a.pdf"* ]]
    [[ "$log" == *"b.pdf"* ]]
}

@test "expands ** recursively" {
    make_pdf top.pdf
    make_pdf sub/nested.pdf
    run "$SCRIPT" '**/*.pdf'
    [[ "$status" -eq 0 ]]
    log="$(cat "$MOCK_OPEN_LOG")"
    [[ "$log" == *"top.pdf"* ]]
    [[ "$log" == *"nested.pdf"* ]]
}

@test "empty glob fails" {
    run "$SCRIPT" '*.pdf'
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"matched no files"* ]] || [[ "$output" == *"no PDF files"* ]]
}

@test "non-PDF is skipped" {
    echo x > note.txt
    make_pdf a.pdf
    run "$SCRIPT" note.txt a.pdf
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"not a PDF"* ]]
    [[ "$(cat "$MOCK_OPEN_LOG")" == *"a.pdf"* ]]
}

@test "missing file is skipped" {
    make_pdf a.pdf
    run "$SCRIPT" missing.pdf a.pdf
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"not found"* ]]
}

@test "dedup warns" {
    make_pdf a.pdf
    run "$SCRIPT" a.pdf a.pdf
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"more than once"* ]]
}

@test "verbose reports opens" {
    make_pdf a.pdf
    run "$SCRIPT" -v a.pdf
    [[ "$status" -eq 0 ]]
    [[ "$output" == *"opening a.pdf"* ]]
}

@test "quiet suppresses verbose" {
    make_pdf a.pdf
    run "$SCRIPT" -v -q a.pdf
    [[ "$status" -eq 0 ]]
    [[ "$output" != *"opening"* ]]
}

@test "open failure exits 1" {
    make_pdf a.pdf
    MOCK_OPEN_FAIL=1 run "$SCRIPT" a.pdf
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"failed to open"* ]]
}

@test "cannot combine --all with filenames" {
    make_pdf a.pdf
    run "$SCRIPT" --all a.pdf
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"cannot combine"* ]]
}

@test "no args exits 1" {
    run "$SCRIPT"
    [[ "$status" -eq 1 ]]
    [[ "$output" == *"no files specified"* ]]
}

@test "PDF Expert missing without skip check" {
    make_pdf a.pdf
    unset PDFOPEN_SKIP_APP_CHECK
    # Only fail if app truly absent
    if [ ! -d "/Applications/PDF Expert.app" ] && \
       [ ! -d "$HOME/Applications/PDF Expert.app" ]; then
        run "$SCRIPT" a.pdf
        [[ "$status" -eq 1 ]]
        [[ "$output" == *"PDF Expert not found"* ]]
    else
        skip "PDF Expert is installed"
    fi
}
