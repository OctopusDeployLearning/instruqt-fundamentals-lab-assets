# Created one after another so the dashboard shows them in this order.
# Track setup deletes the image's own Development, Test and Production
# environments first, because Production would collide by name.

resource "octopusdeploy_environment" "sqa" {
  space_id                     = var.space_id
  name                         = "SQA"
  description                  = "Software quality assurance"
  allow_dynamic_infrastructure = true
  use_guided_failure           = false
}

resource "octopusdeploy_environment" "uat" {
  space_id                     = var.space_id
  name                         = "UAT"
  description                  = "User acceptance testing"
  allow_dynamic_infrastructure = true
  use_guided_failure           = false
  depends_on                   = [octopusdeploy_environment.sqa]
}

resource "octopusdeploy_environment" "lead_site_production" {
  space_id                     = var.space_id
  name                         = "Lead Site Production"
  description                  = "Production at the lead site (Fab 11), before the other sites"
  allow_dynamic_infrastructure = true
  use_guided_failure           = false
  depends_on                   = [octopusdeploy_environment.uat]
}

# No ServiceNow change control in the lab, unlike the demo: the sandbox has
# no ServiceNow instance.
resource "octopusdeploy_environment" "production" {
  space_id                     = var.space_id
  name                         = "Production"
  description                  = "Production at every other site"
  allow_dynamic_infrastructure = true
  use_guided_failure           = false
  depends_on                   = [octopusdeploy_environment.lead_site_production]
}
