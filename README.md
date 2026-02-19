# Azure AI Foundry – Terraform (azapi)

Creates an Azure AI Foundry (Cognitive Services) account and a default project
using the `azapi` provider with the `Microsoft.CognitiveServices/accounts@2025-06-01`
and `Microsoft.CognitiveServices/accounts/projects@2025-06-01` resource types.


## New Foundry Portal Experience constraints

- `kind` must be `AIServices`
- `allowProjectManagement` must be `true`
- `customSubDomainName` is required (globally unique)
- Custom domains and private endpoints are **not supported** by the new portal
- Region must support the new experience (e.g. `northcentralus`)

## Usage

1. Copy the example variables file:

   ```
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` — set `account_name`, `custom_subdomain_name`, and
   `resource_group_id` at a minimum.

3. Deploy:

   ```
   terraform init
   terraform plan
   terraform apply
   ```
