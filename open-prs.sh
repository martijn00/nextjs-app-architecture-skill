#!/usr/bin/env bash
# Opens the eight skill PRs from martijn00's fork into aurorascharff/nextjs-app-architecture-skill.
# Run from a clone of the fork with `gh` signed in as martijn00:
#   git fetch origin pr-tools && bash <(git show origin/pr-tools:open-prs.sh)
set -euo pipefail
upstream=aurorascharff/nextjs-app-architecture-skill
branches=(nextjs-16-currency cache-components-auth-data loading-skeletons-weight sessions-tenancy-proxy app-shell-chrome live-updates-assistant i18n-root-params offline)
tmp=$(mktemp -d)
for b in "${branches[@]}"; do
  git show "origin/pr-tools:pr/$b.md" > "$tmp/$b.md"
  title=$(head -1 "$tmp/$b.md" | sed 's/^# //')
  tail -n +2 "$tmp/$b.md" > "$tmp/$b.body.md"
  if gh pr list --repo "$upstream" --head "$b" --state open --json number --jq '.[0].number' | grep -q .; then
    echo "skip $b: a PR is already open"
    continue
  fi
  gh pr create --repo "$upstream" --base main --head "martijn00:$b" --title "$title" --body-file "$tmp/$b.body.md"
done
rm -rf "$tmp"
