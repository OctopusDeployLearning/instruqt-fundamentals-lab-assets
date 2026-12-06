# Photo starts in the database with an empty deployment process. The learner
# adds the Platform Hub template (challenge 2) and moves Photo to version
# control (challenge 3).

resource "octopusdeploy_project" "photo" {
  space_id                          = var.space_id
  name                              = "Photo"
  description                       = "Manufacturing service deployed to every site"
  lifecycle_id                      = octopusdeploy_lifecycle.manufacturing.id
  project_group_id                  = octopusdeploy_project_group.it_manufacturing.id
  tenanted_deployment_participation = "Tenanted"
  included_library_variable_sets    = [octopusdeploy_library_variable_set.manufacturing_shared.id]

  connectivity_policy {
    allow_deployments_to_no_targets = false
    exclude_unhealthy_targets       = true
    skip_machine_behavior           = "SkipUnavailableMachines"
  }

  template {
    name          = "Photo.SiteSlug"
    label         = "Site slug"
    help_text     = "Short name of the site, used in the namespace"
    default_value = "#{Octopus.Deployment.Tenant.Name | ToLower | Replace \" \" \"-\"}"
    display_settings = {
      "Octopus.ControlType" = "SingleLineText"
    }
  }
}

resource "octopusdeploy_tenant_project" "photo" {
  for_each        = local.tenant_ids
  space_id        = var.space_id
  tenant_id       = each.value
  project_id      = octopusdeploy_project.photo.id
  environment_ids = local.site_environments[each.key]
}

# The injected failure: 256MB isn't a valid Kubernetes quantity (256Mi is).
# It only applies to Production at high-capacity sites, so only Fab 16 fails
# and SQA and UAT never see it.
resource "octopusdeploy_variable" "memory_limit" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Photo.MemoryLimit"
  type     = "String"
  value    = "128Mi"
}

resource "octopusdeploy_variable" "memory_limit_high_capacity_production" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Photo.MemoryLimit"
  type     = "String"
  value    = "256MB"

  scope {
    environments = [octopusdeploy_environment.production.id]
    tenant_tags  = [octopusdeploy_tag.capacity_high.canonical_tag_name]
  }
}

resource "octopusdeploy_variable" "bg_color" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Photo.BgColor"
  type     = "String"
  value    = "#2C3E50"
}

resource "octopusdeploy_variable" "bg_color_sqa" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Photo.BgColor"
  type     = "String"
  value    = "#5D6D7E"

  scope {
    environments = [octopusdeploy_environment.sqa.id]
  }
}

resource "octopusdeploy_variable" "bg_color_uat" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Photo.BgColor"
  type     = "String"
  value    = "#B9770E"

  scope {
    environments = [octopusdeploy_environment.uat.id]
  }
}

resource "octopusdeploy_variable" "namespace" {
  owner_id = octopusdeploy_project.photo.id
  name     = "Kubernetes.Namespace"
  type     = "String"
  value    = "photo-#{Photo.SiteSlug}-#{Octopus.Environment.Name | ToLower | Replace \" \" \"-\"}"
}

resource "octopusdeploy_variable" "bypass_mutex" {
  owner_id = octopusdeploy_project.photo.id
  name     = "OctopusBypassDeploymentMutex"
  type     = "String"
  value    = "True"
}
