#!/usr/bin/env bash
# Run on your own machine after:  gh auth login
# Creates the 4 project repos and the profile repo (PrashantPatil240/PrashantPatil240).
set -euo pipefail
OWNER=PrashantPatil240
for r in azure-landing-zone-governance azure-devsecops-cicd-pipelines azure-cloud-migration-blueprint azure-finops-iam-automation; do
  ( cd "$r" && git init -q -b main && git add -A && git commit -q -m "Initial commit: $r" \
    && gh repo create "$OWNER/$r" --public --source=. --remote=origin --push )
done
# Profile repo must be named exactly like the username to show on the profile page.
( cd profile && git init -q -b main && git add -A && git commit -q -m "Profile README" \
  && gh repo create "$OWNER/$OWNER" --public --source=. --remote=origin --push )
echo "Done. Open https://github.com/$OWNER"
echo "Then: Actions tab of $OWNER/$OWNER -> 'Generate contribution snake' -> Run workflow (once)."
