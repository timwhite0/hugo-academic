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

# Stop if pages from a local preview (`hugo server`) are about to be published.
# This checks the staged files, which a running preview can no longer change.
check_no_preview_pages() {
  local found status=0
  git -C public add -A
  found=$(git -C public grep --cached -lE \
    '/livereload\.js\?|(href|content)="?https?://(localhost|127\.0\.0\.1)[:/]' \
    -- '*.html') || status=$?
  # git grep exits with 1 when nothing matches, and higher on a real error.
  if [ "$status" -gt 1 ]; then
    echo "Could not check public/ for preview pages. Nothing was published." >&2
    exit 1
  elif [ "$status" -eq 0 ]; then
    echo "Found local preview pages in public/, so nothing was published:" >&2
    echo "$found" | sed -n '1,5s/^/  /p' >&2
    echo "Stop any running \`hugo server\`, then run this script again." >&2
    exit 1
  fi
}

commit_staged_and_push() {
  # Skip the commit if there is nothing new, but still push earlier commits.
  if ! git -C "$1" diff --cached --quiet; then
    git -C "$1" commit -m "$2"
  fi
  git -C "$1" push
}

hugo

# Publish public/ first so the source commit records the new submodule version.
check_no_preview_pages
commit_staged_and_push public "$1"

git add -A
commit_staged_and_push . "$1"
