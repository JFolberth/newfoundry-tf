output "foundry_account_id" {
  description = "Resource ID of the new Foundry account."
  value       = azapi_resource.foundry_account.id
}

output "default_project_id" {
  description = "Resource ID of the default project."
  value       = azapi_resource.default_project.id
}
