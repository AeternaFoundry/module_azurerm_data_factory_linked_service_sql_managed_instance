variable "data_factory_linked_service_sql_managed_instances" {
  description = <<EOT
Map of data_factory_linked_service_sql_managed_instances, attributes below
Required:
    - data_factory_id
    - name
Optional:
    - annotations
    - connection_string
    - connection_string_key_vault_id (with connection_string_key_vault_secret_name, reads connection_string from Key Vault instead)
    - connection_string_key_vault_secret_name (with connection_string_key_vault_id, reads connection_string from Key Vault instead)
    - description
    - integration_runtime_name
    - parameters
    - service_principal_id
    - service_principal_key
    - service_principal_key_key_vault_id (with service_principal_key_key_vault_secret_name, reads service_principal_key from Key Vault instead)
    - service_principal_key_key_vault_secret_name (with service_principal_key_key_vault_id, reads service_principal_key from Key Vault instead)
    - tenant
    - key_vault_connection_string (block):
        - linked_service_name (required)
        - secret_name (required)
    - key_vault_password (block):
        - linked_service_name (required)
        - secret_name (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    data_factory_id                             = string
    name                                        = string
    annotations                                 = optional(list(string))
    connection_string                           = optional(string)
    connection_string_key_vault_id              = optional(string)
    connection_string_key_vault_secret_name     = optional(string)
    description                                 = optional(string)
    integration_runtime_name                    = optional(string)
    parameters                                  = optional(map(string))
    service_principal_id                        = optional(string)
    service_principal_key                       = optional(string)
    service_principal_key_key_vault_id          = optional(string)
    service_principal_key_key_vault_secret_name = optional(string)
    tenant                                      = optional(string)
    key_vault_connection_string = optional(object({
      linked_service_name = string
      secret_name         = string
    }))
    key_vault_password = optional(object({
      linked_service_name = string
      secret_name         = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        (v.connection_string_key_vault_id == null) == (v.connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both connection_string_key_vault_id and connection_string_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        (v.service_principal_key_key_vault_id == null) == (v.service_principal_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both service_principal_key_key_vault_id and service_principal_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        !can(regex("^[-.+?/<>*%&:\\\\]+$", v.name))
      )
    ])
    error_message = "any of '-' '.', '+', '?', '/', '<', '>', '*', '%', '&', ':', '\\', are not allowed"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.annotations == null || (alltrue([for x in v.annotations : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.connection_string == null || (length(v.connection_string) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.integration_runtime_name == null || (length(v.integration_runtime_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.key_vault_connection_string == null || (length(v.key_vault_connection_string.linked_service_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.key_vault_connection_string == null || (length(v.key_vault_connection_string.secret_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.key_vault_password == null || (length(v.key_vault_password.linked_service_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.key_vault_password == null || (length(v.key_vault_password.secret_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.parameters == null || (alltrue([for x in v.parameters : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.service_principal_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.service_principal_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.service_principal_key == null || (length(v.service_principal_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_sql_managed_instances : (
        v.tenant == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.tenant)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

