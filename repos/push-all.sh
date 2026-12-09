#!/usr/bin/env bash
# Run on your own machine after:  gh auth login
set -euo pipefail
OWNER=PrashantPatil240
for r in azure-landing-zone-governance azure-devsecops-cicd-pipelines azure-cloud-migration-blueprint azure-finops-iam-automation; do
  (cd "$r" && gh repo create "$OWNER/$r" --public --source=. --remote=origin --push)
done
echo "Done. Now update the profile repo:  cd <profile-repo> && git pull && copy README.md && git push"
