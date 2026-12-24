policytest {
  targets = ["azapi_managed_devops_pool.policy.hcl"]
}

locals {
  pool = "Microsoft.DevOpsInfrastructure/pools@2024-10-19"
}

# What the module builds when only the required inputs are given.
resource "azapi_resource" "module_defaults" {
  attrs = {
    type = local.pool
    body = {
      properties = {
        agentProfile = { kind = "Stateless" }
      }
    }
  }
}

resource "azapi_resource" "stateful" {
  expect_failure = true
  attrs = {
    type = local.pool
    body = {
      properties = {
        agentProfile = { kind = "Stateful", maxAgentLifetime = "7.00:00:00" }
      }
    }
  }
}

# Azure takes a resource type in any capitals.
resource "azapi_resource" "stateful_in_other_capitals" {
  expect_failure = true
  attrs = {
    type = "microsoft.devopsinfrastructure/Pools@2025-01-21"
    body = {
      properties = {
        agentProfile = { kind = "Stateful" }
      }
    }
  }
}

resource "azapi_resource" "no_agent_profile" {
  expect_failure = true
  attrs = {
    type = local.pool
    body = {
      properties = {}
    }
  }
}

# Another kind of resource is left alone.
resource "azapi_resource" "other_type" {
  attrs = {
    type = "Microsoft.DevCenter/projects@2025-02-01"
    body = {
      properties = {}
    }
  }
}
