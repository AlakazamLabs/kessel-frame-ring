#!/bin/sh
# The publish gates for kessel-frame-ring on this machine: clippy
# (-D warnings) and the tests. On a Mac, also the package check (cargo
# package reads git status, which works there).
# Usage:
#   sh scripts/check-all.sh
set -eu
# Runs from the crate's folder (the root of its own repository, or a member
# of a larger workspace), wherever it is called from.
cd "$(dirname "$0")/.."
echo "== clippy"
cargo clippy -p kessel-frame-ring --all-targets -- -D warnings
echo "== tests"
cargo test -p kessel-frame-ring
if [ "$(uname -s)" = Darwin ]; then
    echo "== package"
    sh scripts/check-package.sh
fi
echo "== all gates pass"
