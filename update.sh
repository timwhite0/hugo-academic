#!/bin/bash
# Build the site, publish it, and save the source.
# Usage: ./update.sh "commit message"

# Stop at the first error, so a failed build or push is never published past.
set -euo pipefail

if [ -z "${1:-}" ]; then
  echo "You need to specify the changes to commit as an argument" >&2
  exit 1
fi

cd "$(dirname "$0")"

commit_and_push() {
  git -C "$1" add -A
  # Skip the commit if there is nothing new, but still push earlier commits.
  if ! git -C "$1" diff --cached --quiet; then
    git -C "$1" commit -m "$2"
  fi
  git -C "$1" push
}

hugo

# Publish public/ first so the source commit records the new submodule version.
commit_and_push public "$1"
commit_and_push . "$1"
