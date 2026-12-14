# Usage instructions

## What the module creates

- `azurerm_resource_group`: a resource group.
- `azurerm_storage_account`: a storage account in that resource group and in the same region.

## Requirements

| Tool | Version |
|---|---|
| Terraform | >= 1.3.0 |
| Provider `hashicorp/azurerm` | >= 3.0.0, < 5.0.0 |
| Azure CLI | installed, with an active `az login` session |

## Usage

Create a `main.tf` file in your project:

```hcl
provider "azurerm" {
  features {}
}

module "resource_group_storage" {
  source  = "Eugene456/resource_group_storage/azurerm"
  version = "1.0.0"

  resource_group_name              = "rg-myapp-dev"
  resource_group_location          = "West Europe"
  storage_account_name             = "mystorage12345" # must be globally unique
  storage_account_tier             = "Standard"
  storage_account_replication_type = "LRS"

  storage_account_tag = {
    environment = "dev"
  }
}

output "blob_endpoint" {
  value = module.resource_group_storage.storage_blob_address
}
```

With `azurerm` 4.x you also have to provide a subscription ID, for example through an environment variable:

```bash
export ARM_SUBSCRIPTION_ID=$(az account show --query id --output tsv)
```

PowerShell:

```powershell
$env:ARM_SUBSCRIPTION_ID = az account show --query id --output tsv
```

Then run:

```bash
az login
terraform init
terraform plan
terraform apply
```

To remove the created resources:

```bash
terraform destroy
```

## Inputs

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `resource_group_name` | Name of the resource group. 1-90 characters. | `string` | `"rg-storage-example"` | no |
| `resource_group_location` | Azure region for both resources. | `string` | `"West Europe"` | no |
| `storage_account_name` | Name of the storage account. Globally unique, 3-24 characters, lowercase letters and digits only. | `string` | none | **yes** |
| `storage_account_tier` | `Standard` or `Premium`. | `string` | `"Standard"` | no |
| `storage_account_replication_type` | `LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS` or `RAGZRS`. | `string` | `"LRS"` | no |
| `storage_account_tag` | Tags for the storage account. | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|---|---|
| `resource_group_name` | Name of the created resource group. |
| `storage_account_name` | Name of the created storage account. |
| `storage_blob_address` | Primary blob service endpoint of the storage account. |
