#!/usr/bin/env bash
# One-command push of this project into your existing GitHub repo.
# Usage (Git Bash on Windows, macOS or Linux):
#   bash push-to-github.sh https://github.com/YOUR-USERNAME/Mahaa.git
set -euo pipefail
REPO_URL="${1:?Usage: bash push-to-github.sh https://github.com/YOUR-USERNAME/Mahaa.git}"
SRC="$(cd "$(dirname "$0")" && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git clone "$REPO_URL" "$TMP/repo"
cd "$TMP/repo"
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then git checkout -B main; fi
BR="$(git branch --show-current 2>/dev/null || true)"
if [ -z "$BR" ]; then BR=main; git checkout -B main; fi
find . -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
cp -R "$SRC"/. .
rm -f push-to-github.sh
rm -rf .git/hooks/.DS_Store 2>/dev/null || true
git add -A
if git diff --cached --quiet; then echo "Nothing to push: repo already has this exact version."; exit 0; fi
git commit -m "Mahaa Digital IT: full website (109 pages, Cloudflare Pages ready)"
git push origin "$BR"
echo "Done. Pushed to $REPO_URL on branch $BR"
