#!/usr/bin/env bash
# Creates an Entra ID app registration with a GitHub OIDC federated credential,
# so pipelines authenticate without stored secrets.
#
# Usage: ./setup-oidc.sh <github-org-or-user> <repo> <environment> <subscription-id>
set -euo pipefail

if [ "$#" -ne 4 ]; then
  echo "Usage: $0 <github-owner> <repo> <environment> <subscription-id>" >&2
  exit 1
fi

OWNER="$1"; REPO="$2"; ENVIRONMENT="$3"; SUBSCRIPTION_ID="$4"
APP_NAME="gh-${REPO}-${ENVIRONMENT}"

APP_ID=$(az ad app create --display-name "$APP_NAME" --query appId -o tsv)
az ad sp create --id "$APP_ID" >/dev/null

az ad app federated-credential create --id "$APP_ID" --parameters "{
  \"name\": \"github-${ENVIRONMENT}\",
  \"issuer\": \"https://token.actions.githubusercontent.com\",
  \"subject\": \"repo:${OWNER}/${REPO}:environment:${ENVIRONMENT}\",
  \"audiences\": [\"api://AzureADTokenExchange\"]
}"

# Least privilege: Contributor on the target subscription only.
az role assignment create \
  --assignee "$APP_ID" \
  --role Contributor \
  --scope "/subscriptions/${SUBSCRIPTION_ID}"

echo "Set these GitHub environment secrets for '${ENVIRONMENT}':"
echo "  ARM_CLIENT_ID=${APP_ID}"
echo "  ARM_TENANT_ID=$(az account show --query tenantId -o tsv)"
echo "  ARM_SUBSCRIPTION_ID=${SUBSCRIPTION_ID}"
