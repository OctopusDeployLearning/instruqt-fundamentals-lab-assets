# Sites are tenants. Fab 11 is the lead site; Fab 16 is the only high-capacity site.

resource "octopusdeploy_tenant" "fab_10n" {
  space_id    = var.space_id
  name        = "Fab 10N"
  description = "Fab 10 North"
  tenant_tags = [
    octopusdeploy_tag.region_north_america.canonical_tag_name,
    octopusdeploy_tag.facility_type_production.canonical_tag_name,
    octopusdeploy_tag.capacity_standard.canonical_tag_name,
  ]
}

resource "octopusdeploy_tenant" "fab_11" {
  space_id    = var.space_id
  name        = "Fab 11"
  description = "Fab 11, lead site"
  tenant_tags = [
    octopusdeploy_tag.region_north_america.canonical_tag_name,
    octopusdeploy_tag.facility_type_production.canonical_tag_name,
    octopusdeploy_tag.capacity_standard.canonical_tag_name,
    octopusdeploy_tag.deployment_lead_site.canonical_tag_name,
  ]
}

resource "octopusdeploy_tenant" "fab_15" {
  space_id    = var.space_id
  name        = "Fab 15"
  description = "Fab 15"
  tenant_tags = [
    octopusdeploy_tag.region_asia.canonical_tag_name,
    octopusdeploy_tag.facility_type_production.canonical_tag_name,
    octopusdeploy_tag.capacity_standard.canonical_tag_name,
  ]
}

resource "octopusdeploy_tenant" "fab_16" {
  space_id    = var.space_id
  name        = "Fab 16"
  description = "Fab 16, high-capacity site"
  tenant_tags = [
    octopusdeploy_tag.region_asia.canonical_tag_name,
    octopusdeploy_tag.facility_type_production.canonical_tag_name,
    octopusdeploy_tag.capacity_high.canonical_tag_name,
  ]
}

resource "octopusdeploy_tenant" "mmp" {
  space_id    = var.space_id
  name        = "MMP"
  description = "MMP"
  tenant_tags = [
    octopusdeploy_tag.region_north_america.canonical_tag_name,
    octopusdeploy_tag.facility_type_production.canonical_tag_name,
    octopusdeploy_tag.capacity_standard.canonical_tag_name,
  ]
}

locals {
  tenant_ids = {
    fab_10n = octopusdeploy_tenant.fab_10n.id
    fab_11  = octopusdeploy_tenant.fab_11.id
    fab_15  = octopusdeploy_tenant.fab_15.id
    fab_16  = octopusdeploy_tenant.fab_16.id
    mmp     = octopusdeploy_tenant.mmp.id
  }

  # Fab 11 is the lead site: it gets Lead Site Production instead of Production.
  site_environments = {
    fab_10n = [octopusdeploy_environment.sqa.id, octopusdeploy_environment.uat.id, octopusdeploy_environment.production.id]
    fab_11  = [octopusdeploy_environment.sqa.id, octopusdeploy_environment.uat.id, octopusdeploy_environment.lead_site_production.id]
    fab_15  = [octopusdeploy_environment.sqa.id, octopusdeploy_environment.uat.id, octopusdeploy_environment.production.id]
    fab_16  = [octopusdeploy_environment.sqa.id, octopusdeploy_environment.uat.id, octopusdeploy_environment.production.id]
    mmp     = [octopusdeploy_environment.sqa.id, octopusdeploy_environment.uat.id, octopusdeploy_environment.production.id]
  }
}
