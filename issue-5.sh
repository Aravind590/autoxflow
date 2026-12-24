#!/usr/bin/env bash
set -euo pipefail

repo="manish08k/autoxflow"
n=5
title="Test parallel execution levels"
branch="fix/issue-$n"

gh auth status
login=$(gh api user --jq .login)

git switch "$branch"
git fetch upstream main
gh issue view "$n" -R "$repo" --json title,body

echo "Implement the issue now."
echo "Press Enter after completing your changes."
read -r

git add -A

if git diff --cached --quiet; then
    echo "No changes to commit."
    exit 1
fi

git commit -m "$title"
git push -u origin "$branch"

gh pr create \
    --repo "$repo" \
    --base main \
    --head "$login:$branch" \
    --title "$title" \
    --body "Closes #$n."

echo "Pull request created successfully."
