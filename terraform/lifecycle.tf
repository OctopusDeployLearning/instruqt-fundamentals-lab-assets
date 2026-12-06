resource "octopusdeploy_lifecycle" "manufacturing" {
  space_id    = var.space_id
  name        = "Manufacturing"
  description = "SQA and UAT deploy automatically. Lead Site Production is optional. Production is manual."

  release_retention_with_strategy {
    quantity_to_keep = 10
    unit             = "Days"
    strategy         = "Count"
  }

  tentacle_retention_with_strategy {
    quantity_to_keep = 5
    unit             = "Days"
    strategy         = "Count"
  }

  phase {
    name                                  = "SQA"
    is_optional_phase                     = false
    minimum_environments_before_promotion = 1
    automatic_deployment_targets          = [octopusdeploy_environment.sqa.id]
  }

  phase {
    name                                  = "UAT"
    is_optional_phase                     = false
    minimum_environments_before_promotion = 1
    automatic_deployment_targets          = [octopusdeploy_environment.uat.id]
  }

  phase {
    name                                  = "Lead Site Production"
    is_optional_phase                     = true
    minimum_environments_before_promotion = 0
    optional_deployment_targets           = [octopusdeploy_environment.lead_site_production.id]
  }

  phase {
    name                                  = "Production"
    is_optional_phase                     = false
    minimum_environments_before_promotion = 0
    optional_deployment_targets           = [octopusdeploy_environment.production.id]
  }
}
