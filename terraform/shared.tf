resource "octopusdeploy_project_group" "it_manufacturing" {
  space_id    = var.space_id
  name        = "IT Manufacturing"
  description = "Manufacturing services deployed to every site"
}

# Stands in for Micron's centrally managed facility variable sets.
resource "octopusdeploy_library_variable_set" "manufacturing_shared" {
  space_id    = var.space_id
  name        = "Manufacturing Shared"
  description = "Shared settings for every manufacturing service. Managed by the platform team."
}

resource "octopusdeploy_variable" "image_registry" {
  owner_id = octopusdeploy_library_variable_set.manufacturing_shared.id
  name     = "Manufacturing.ImageRegistry"
  type     = "String"
  value    = var.image_registry
}

# Stands in for Micron's Artifactory. The lab's CI workflow packages the
# chart and uploads it to Gitea's Helm registry.
resource "octopusdeploy_helm_feed" "charts" {
  space_id = var.space_id
  name     = "Helm charts"
  feed_uri = "${var.gitea_internal_url}/api/packages/${var.gitea_username}/helm"
  username = var.gitea_username
  password = var.gitea_password
}
