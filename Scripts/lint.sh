#!/bin/sh
set -eu

REPO_ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

if ! command -v swiftlint >/dev/null 2>&1; then
    echo "error: SwiftLint is missing. Run make bootstrap."
    exit 1
fi

REQUIRED_VERSION=$(cat "$REPO_ROOT/.swiftlint-version")
INSTALLED_VERSION=$(swiftlint version)
if [ "$INSTALLED_VERSION" != "$REQUIRED_VERSION" ]; then
    echo "error: SwiftLint $REQUIRED_VERSION is required; found $INSTALLED_VERSION. Run make bootstrap."
    exit 1
fi

cd "$REPO_ROOT"
exec swiftlint lint --config .swiftlint.yml --strict --no-cache --quiet
