output "nsg_ids" {
  description = "IDs of all created Network Security Groups"
  value = {
    for key, mod in module.gquea-nsg : key => mod.nsg_id
  }
}

output "nsg_names" {
  description = "Names of all created NSGs"
  value = {
    for key, mod in module.gquea-nsg : key => mod.nsg_name
  }
}

output "openai_account" {
  description = "OpenAI account details"
  value = {
    id                  = module.openai_account.openai_account_id
    name                = module.openai_account.openai_account_name
    endpoint            = module.openai_account.openai_account_endpoint
    primary_access_key  = module.openai_account.openai_account_primary_access_key
    location            = module.openai_account.openai_account_location
    resource_group_name = module.openai_account.openai_account_resource_group_name
  }
  sensitive = true
}

output "openai_private_endpoints" {
  description = "OpenAI private endpoint details"
  value       = try(module.openai_account.openai_private_endpoints, {})
}

output "openai_diagnostic_settings" {
  description = "OpenAI diagnostic settings details"
  value       = try(module.openai_account.openai_diagnostic_settings, {})
}

# Outputs for AI Language Service
output "open_ai_lang" {
  description = "AI Language service account details"
  value = {
    id                  = module.open_ai_lang.ai_language_account_id
    name                = module.open_ai_lang.ai_language_account_name
    endpoint            = module.open_ai_lang.ai_language_account_endpoint
    primary_access_key  = module.open_ai_lang.ai_language_account_primary_access_key
    location            = module.open_ai_lang.ai_language_account_location
    resource_group_name = module.open_ai_lang.ai_language_account_resource_group_name
  }
  sensitive = true
}

output "ai_language_private_endpoints" {
  description = "AI Language service private endpoint details"
  value       = try(module.open_ai_lang.ai_language_private_endpoints, {})
}

output "ai_language_diagnostic_settings" {
  description = "AI Language service diagnostic settings details"
  value       = try(module.open_ai_lang.ai_language_diagnostic_settings, {})
}


output "mongodb_cluster_id" {
  description = "The ID of the MongoDB vCore cluster"
  value       = module.mongodb_cluster.mongo_cluster_id
}

output "mongodb_cluster_name" {
  description = "The name of the MongoDB vCore cluster"
  value       = module.mongodb_cluster.mongo_cluster_name
}

output "gqea_storage_account" {
  description = "Storage account details"
  value = {
    id                      = module.gqea-storage_account.storage_account_id
    name                    = module.gqea-storage_account.storage_account_name
  }
}


output "windows_vm" {
  description = "VM  details"
  value = {
    id = module.gqea_vms.vm_id
    name = module.gqea_vms.vm_name
    vm_computer_name = module.gqea_vms.vm_computer_name
  }
  } 
