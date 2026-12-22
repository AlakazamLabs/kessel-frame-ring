#!/bin/sh
# Check kessel-frame-ring's public API against a published version with
# cargo-semver-checks: a patch release must report no breaking change.
# Uses cargo-semver-checks from PATH, else fetches its release binary for
# this machine into a temporary folder.
# Usage:
#   sh scripts/check-semver.sh [baseline] [release-type]
# Defaults: baseline 0.1.0, release type patch.
set -eu
# Runs from the crate's folder (the root of its own repository, or a member
# of a larger workspace), wherever it is called from.
cd "$(dirname "$0")/.."
baseline=${1:-0.1.0}
release=${2:-patch}
if ! command -v cargo-semver-checks >/dev/null 2>&1; then
    host=$(rustc -vV | sed -n 's/^host: //p')
    bin=$(mktemp -d)
    curl -sSfL "https://github.com/obi1kenobi/cargo-semver-checks/releases/latest/download/cargo-semver-checks-$host.tar.gz" | tar -xz -C "$bin"
    PATH="$bin:$PATH"
    export PATH
fi
cargo semver-checks --version
cargo semver-checks -p kessel-frame-ring --baseline-version "$baseline" --release-type "$release"
