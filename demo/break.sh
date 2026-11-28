#!/usr/bin/env sh
# Makes the "developer" commit that breaks the build, and pushes it.
# Usage, from the repository root:  sh demo/break.sh [branch]   (no branch: pushes to main)
set -e
cd "$(dirname "$0")/.."
[ -n "$1" ] && git switch -c "$1"
cp -R demo/break/. .
git add README.md shop
git commit -q -F demo/commit-message.txt
if [ -n "$1" ]; then git push -q -u origin "$1"; else git push -q; fi
git log --oneline -1
