#!/usr/bin/env bats
#
# Tests for plugins/ck/skills/doc-review-commands/tools/analyzer.sh
#
# Each test runs in its own git repo under $BATS_TEST_TMPDIR, with HOME moved
# there too, so a write outside the repo shows up as a failure.
#

SCRIPT="$BATS_TEST_DIRNAME/../plugins/ck/skills/doc-review-commands/tools/analyzer.sh"

setup() {
    export HOME="$BATS_TEST_TMPDIR/home"
    REPO="$BATS_TEST_TMPDIR/repo"
    mkdir -p "$HOME" "$REPO"
    cd "$REPO"
    printf '# Demo\n\nRelease v1.2.3. See [the rules](AGENTS.md).\n' >README.md
    printf '# Rules\n\nAn AI agent reads this file.\n' >AGENTS.md
    git init -q
    git add .
    git -c user.name=test -c user.email=test@example.invalid commit -q -m init
}

@test "help runs under the bash on PATH (3.2 on macOS)" {
    run bash "$SCRIPT" help
    [ "$status" -eq 0 ]
    [[ "$output" == *"Usage:"* ]]
}

@test "all exits 0 and writes nothing in the repo or under HOME" {
    run bash "$SCRIPT" all
    [ "$status" -eq 0 ]
    [ -z "$(git status --porcelain)" ]
    [ ! -e "$HOME/.cache" ]
}

@test "all keeps a root AGENTS.md at the root" {
    run bash "$SCRIPT" all
    echo "$output" | grep -q 'AGENTS.md.* - Keep at root'
}

@test "lint stops when a tool is missing and does not install it" {
    mkdir -p "$BATS_TEST_TMPDIR/bin"
    printf '#!/bin/sh\ntouch "%s/npm-ran"\n' "$BATS_TEST_TMPDIR" >"$BATS_TEST_TMPDIR/bin/npm"
    chmod +x "$BATS_TEST_TMPDIR/bin/npm"
    # /usr/bin:/bin has bash and git but no markdownlint or prettier.
    run env PATH="$BATS_TEST_TMPDIR/bin:/usr/bin:/bin" bash "$SCRIPT" lint
    [ "$status" -ne 0 ]
    [ ! -e "$BATS_TEST_TMPDIR/npm-ran" ]
}
