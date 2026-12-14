# terraform-azurerm-resource_group_storage

Terraform module that creates an Azure Resource Group and a Storage Account inside it.

```hcl
module "resource_group_storage" {
  source  = "Eugene456/resource_group_storage/azurerm"
  version = "1.0.0"

  storage_account_name = "mystorage12345" # must be globally unique
}
```

See [INSTRUCTION.md](INSTRUCTION.md) for requirements, inputs, outputs and usage steps.

## License

[MIT](LICENSE)
