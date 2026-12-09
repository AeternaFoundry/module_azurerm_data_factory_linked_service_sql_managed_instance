data "azurerm_key_vault_secret" "connection_string" {
  for_each     = { for k, v in var.data_factory_linked_service_sql_managed_instances : k => v if v.connection_string_key_vault_id != null && v.connection_string_key_vault_secret_name != null }
  name         = each.value.connection_string_key_vault_secret_name
  key_vault_id = each.value.connection_string_key_vault_id
}
data "azurerm_key_vault_secret" "service_principal_key" {
  for_each     = { for k, v in var.data_factory_linked_service_sql_managed_instances : k => v if v.service_principal_key_key_vault_id != null && v.service_principal_key_key_vault_secret_name != null }
  name         = each.value.service_principal_key_key_vault_secret_name
  key_vault_id = each.value.service_principal_key_key_vault_id
}
resource "azurerm_data_factory_linked_service_sql_managed_instance" "data_factory_linked_service_sql_managed_instances" {
  for_each = var.data_factory_linked_service_sql_managed_instances

  data_factory_id          = each.value.data_factory_id
  name                     = each.value.name
  annotations              = each.value.annotations
  connection_string        = each.value.connection_string != null ? each.value.connection_string : try(data.azurerm_key_vault_secret.connection_string[each.key].value, null)
  description              = each.value.description
  integration_runtime_name = each.value.integration_runtime_name
  parameters               = each.value.parameters
  service_principal_id     = each.value.service_principal_id
  service_principal_key    = each.value.service_principal_key != null ? each.value.service_principal_key : try(data.azurerm_key_vault_secret.service_principal_key[each.key].value, null)
  tenant                   = each.value.tenant

  dynamic "key_vault_connection_string" {
    for_each = each.value.key_vault_connection_string != null ? [each.value.key_vault_connection_string] : []
    content {
      linked_service_name = key_vault_connection_string.value.linked_service_name
      secret_name         = key_vault_connection_string.value.secret_name
    }
  }

  dynamic "key_vault_password" {
    for_each = each.value.key_vault_password != null ? [each.value.key_vault_password] : []
    content {
      linked_service_name = key_vault_password.value.linked_service_name
      secret_name         = key_vault_password.value.secret_name
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

