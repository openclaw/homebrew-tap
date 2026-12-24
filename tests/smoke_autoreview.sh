#!/bin/bash
set -euo pipefail

# This lifecycle test owns only a disposable hosted runner's installation.
test "${GITHUB_ACTIONS:-}" = true
test -n "${RUNNER_TEMP:-}"
if [[ "$(uname -s)" == Linux ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

formula=openclaw/tap/autoreview
brew tap --custom-remote openclaw/tap "$GITHUB_WORKSPACE"
tap="$(brew --repository openclaw/tap)"
test "$(git -C "$tap" rev-parse HEAD)" = "$(git rev-parse HEAD)"
cmp Formula/autoreview.rb "$tap/Formula/autoreview.rb"
brew trust --formula "$formula"
brew audit --strict "$formula"

preserved="$RUNNER_TEMP/autoreview-user-data"
mkdir -p "$preserved/codex" "$preserved/reports"
printf '%s\n' '{"synthetic":true}' > "$preserved/codex/auth.json"
printf '%s\n' 'synthetic report to preserve' > "$preserved/reports/review.md"
export CODEX_HOME="$preserved/codex"

brew install --build-from-source "$formula"
brew test "$formula"
installed="$(brew --prefix "$formula")"
archive="$(brew --cache "$formula")"
# Homebrew verifies the pinned archive checksum; compare every installed skill byte.
brew ruby tests/verify_autoreview_archive.rb "$archive" "$installed/libexec/skills/autoreview"

before="$("$installed/bin/autoreview" --version)"
brew reinstall --build-from-source "$formula"
test "$("$(brew --prefix "$formula")/bin/autoreview" --version)" = "$before"
brew test "$formula"
brew uninstall "$formula"
test ! -e "$installed"
test "$(cat "$preserved/codex/auth.json")" = '{"synthetic":true}'
test "$(cat "$preserved/reports/review.md")" = 'synthetic report to preserve'
printf '%s\n' 'PASS clean install/reinstall/uninstall; external auth/report fixtures preserved'
