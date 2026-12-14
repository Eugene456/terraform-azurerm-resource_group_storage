variable "resource_group_name" {
  type        = string
  description = "Name of the resource group to create. 1-90 characters: letters, digits, underscores, hyphens, periods and parentheses; cannot end with a period."
  default     = "rg-storage-example"
}

variable "resource_group_location" {
  type        = string
  description = "Azure region for the resource group and the storage account, e.g. \"West Europe\" or \"East US\"."
  default     = "West Europe"
}

variable "storage_account_name" {
  type        = string
  description = "Name of the storage account. Must be globally unique across Azure, 3-24 characters, lowercase letters and digits only."
}

variable "storage_account_tier" {
  type        = string
  description = "Performance tier of the storage account: \"Standard\" or \"Premium\"."
  default     = "Standard"
}

variable "storage_account_replication_type" {
  type        = string
  description = "Replication type of the storage account: \"LRS\", \"GRS\", \"RAGRS\", \"ZRS\", \"GZRS\" or \"RAGZRS\"."
  default     = "LRS"
}

variable "storage_account_tag" {
  type        = map(string)
  description = "Tag as key - value"
  default     = {}
}