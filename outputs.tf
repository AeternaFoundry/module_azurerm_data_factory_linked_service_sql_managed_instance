output "data_factory_linked_service_sql_managed_instances_id" {
  description = "Map of id values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no id are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.id if v.id != null && length(v.id) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_annotations" {
  description = "Map of annotations values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no annotations are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.annotations if v.annotations != null && length(v.annotations) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_connection_string" {
  description = "Map of connection_string values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no connection_string are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.connection_string if v.connection_string != null && length(v.connection_string) > 0 }
  sensitive   = true
}
output "data_factory_linked_service_sql_managed_instances_data_factory_id" {
  description = "Map of data_factory_id values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no data_factory_id are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.data_factory_id if v.data_factory_id != null && length(v.data_factory_id) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_description" {
  description = "Map of description values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no description are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.description if v.description != null && length(v.description) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_integration_runtime_name" {
  description = "Map of integration_runtime_name values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no integration_runtime_name are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.integration_runtime_name if v.integration_runtime_name != null && length(v.integration_runtime_name) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_key_vault_connection_string" {
  description = "Map of key_vault_connection_string values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no key_vault_connection_string are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => one(v.key_vault_connection_string) if v.key_vault_connection_string != null && length(v.key_vault_connection_string) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_key_vault_password" {
  description = "Map of key_vault_password values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no key_vault_password are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => one(v.key_vault_password) if v.key_vault_password != null && length(v.key_vault_password) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_name" {
  description = "Map of name values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no name are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.name if v.name != null && length(v.name) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_parameters" {
  description = "Map of parameters values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no parameters are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.parameters if v.parameters != null && length(v.parameters) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_service_principal_id" {
  description = "Map of service_principal_id values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no service_principal_id are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.service_principal_id if v.service_principal_id != null && length(v.service_principal_id) > 0 }
}
output "data_factory_linked_service_sql_managed_instances_service_principal_key" {
  description = "Map of service_principal_key values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no service_principal_key are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.service_principal_key if v.service_principal_key != null && length(v.service_principal_key) > 0 }
  sensitive   = true
}
output "data_factory_linked_service_sql_managed_instances_tenant" {
  description = "Map of tenant values across all data_factory_linked_service_sql_managed_instances, keyed the same as var.data_factory_linked_service_sql_managed_instances except keys with no tenant are omitted"
  value       = { for k, v in azurerm_data_factory_linked_service_sql_managed_instance.data_factory_linked_service_sql_managed_instances : k => v.tenant if v.tenant != null && length(v.tenant) > 0 }
}

