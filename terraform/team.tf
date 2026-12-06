# The learner signs in as a developer, not an admin, with the same roles as
# the demo's developer persona. Track setup creates the user (the provider's
# user resource needs more than a username and password), then passes its ID.

data "octopusdeploy_user_roles" "all" {
  take = 200
}

locals {
  role_id = { for r in data.octopusdeploy_user_roles.all.user_roles : r.name => r.id }
}

resource "octopusdeploy_team" "developers" {
  space_id    = var.space_id
  name        = "IT Manufacturing developers"
  description = "Developer-level access to IT Manufacturing, as at Micron"
  users       = [var.developer_user_id]

  user_role {
    space_id          = var.space_id
    user_role_id      = local.role_id["Project lead"]
    project_group_ids = [octopusdeploy_project_group.it_manufacturing.id]
  }

  user_role {
    space_id          = var.space_id
    user_role_id      = local.role_id["Project deployer"]
    project_group_ids = [octopusdeploy_project_group.it_manufacturing.id]
  }

  user_role {
    space_id     = var.space_id
    user_role_id = local.role_id["Environment viewer"]
  }
}
