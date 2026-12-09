variable "key_vault_lookup" {
  description = <<EOT
Map of key_vault_lookup, attributes below
Required:
    - name
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name                = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        can(regex("^[a-zA-Z0-9-]{3,24}$", v.name))
      )
    ])
    error_message = "[from validate.VaultName: must match ^[a-zA-Z0-9-]{3,24}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        can(regex("^[a-zA-Z].*[a-zA-Z0-9]$", v.name))
      )
    ])
    error_message = "[from validate.VaultName: must match ^[a-zA-Z].*[a-zA-Z0-9]$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

