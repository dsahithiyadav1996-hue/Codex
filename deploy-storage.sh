#!/usr/bin/env bash
set -euo pipefail

if ! command -v az >/dev/null 2>&1; then
  echo "Azure CLI (az) is required but was not found in PATH." >&2
  exit 1
fi

RESOURCE_GROUP="${1:-}"
LOCATION="${2:-eastus}"
STORAGE_ACCOUNT_NAME="${3:-}"
KEY_VAULT_NAME="${4:-}"

if [[ -z "${RESOURCE_GROUP}" ]]; then
  echo "Usage: $0 <resource-group> [location] [storage-account-name] [key-vault-name]" >&2
  exit 1
fi

az group create --name "${RESOURCE_GROUP}" --location "${LOCATION}" >/dev/null

DEPLOY_ARGS=(
  --resource-group "${RESOURCE_GROUP}"
  --template-file "Azure Storage account"
)

if [[ -n "${STORAGE_ACCOUNT_NAME}" ]]; then
  DEPLOY_ARGS+=(--parameters "storageAccountName=${STORAGE_ACCOUNT_NAME}")
fi

if [[ -n "${KEY_VAULT_NAME}" ]]; then
  DEPLOY_ARGS+=(--parameters "keyVaultName=${KEY_VAULT_NAME}")
fi

DEPLOY_ARGS+=(--parameters "location=${LOCATION}")

echo "Starting deployment to resource group ${RESOURCE_GROUP} in ${LOCATION}..."
az deployment group create "${DEPLOY_ARGS[@]}" --output table

echo "Deployment complete."
