# The secure default of this module's Managed DevOps Pools. In an HCP Terraform or Terraform Enterprise
# policy set it checks every Microsoft.DevOpsInfrastructure/pools written with azapi_resource, whichever
# module or resource block it comes from.
policy {
  required_providers {
    azapi = {
      source  = "Azure/azapi"
      version = ">= 2.0.0, < 3.0.0"
    }
  }
}

resource_policy "azapi_resource" "managed_devops_pool_stateless_agents" {
  enforcement_level = "advisory"

  # Azure compares resource types without case.
  filter = core::startswith(core::lower(attrs.type), "microsoft.devopsinfrastructure/pools@")

  enforce {
    condition     = core::try(attrs.body.properties.agentProfile.kind == "Stateless", false)
    error_message = "Set agentProfile.kind to Stateless in body, so that every job gets a fresh agent and nothing that one job leaves behind reaches the next. In the Libre DevOps module this is agent_profile_kind. Ignore this for a pool whose jobs have to share an agent."
  }
}
