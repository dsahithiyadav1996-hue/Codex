# Azure Storage Account Deployment

This repository contains an ARM template that deploys:

- A **StorageV2** storage account
- Blob service configuration (versioning + soft-delete retention)
- A Key Vault
- A Key Vault secret containing the storage account key

## Prerequisites

- Azure subscription access
- Azure CLI installed (`az`)
- Logged in to Azure:

```bash
az login
az account set --subscription "<subscription-id-or-name>"
```

## Deploy an actual storage account to Azure

Use the helper script:

```bash
./deploy-storage.sh <resource-group> [location] [storage-account-name] [key-vault-name]
```

### Examples

Deploy with generated names:

```bash
./deploy-storage.sh rg-storage-demo eastus
```

Deploy with explicit names:

```bash
./deploy-storage.sh rg-storage-demo eastus mystorageacct123 kv-storage-demo
```

## Deploy directly with Azure CLI

```bash
az group create --name rg-storage-demo --location eastus
az deployment group create \
  --resource-group rg-storage-demo \
  --template-file "Azure Storage account" \
  --parameters location=eastus
```

## Notes

- Storage account names must be globally unique.
- The template includes a unique default storage account name if one is not provided.
- Key Vault name also defaults to a generated unique name when omitted.
