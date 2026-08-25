#!/usr/bin/env bash
# Publish ML Drill to GitHub Pages. Run once; after that, just `git push`.
set -euo pipefail

REPO="${1:-ml-drill}"

command -v git >/dev/null || { echo "git is not installed."; exit 1; }
command -v gh  >/dev/null || { echo "The GitHub CLI (gh) is not installed. See https://cli.github.com — or use Option B in README.md."; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "Not logged in. Run: gh auth login"; exit 1; }

USER="$(gh api user --jq .login)"

if [ ! -d .git ]; then
  git init -q
  git checkout -q -b main
fi
git add -A
git diff --cached --quiet || git commit -q -m "ML Drill"

if gh repo view "$USER/$REPO" >/dev/null 2>&1; then
  git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$USER/$REPO.git"
  git push -u origin main
else
  gh repo create "$REPO" --public --source=. --push
fi

# Turn Pages on (ignore the error if it is already on).
gh api -X POST "repos/$USER/$REPO/pages" \
  -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 \
  || gh api -X PUT "repos/$USER/$REPO/pages" \
     -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true

echo
echo "Pushed. Your app will be live in about a minute at:"
echo "  https://$USER.github.io/$REPO/"
echo
echo "Open that on your phone, then Add to Home Screen."
