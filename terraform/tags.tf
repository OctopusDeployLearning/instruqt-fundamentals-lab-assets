resource "octopusdeploy_tag_set" "region" {
  space_id    = var.space_id
  name        = "Region"
  description = "Geographic region of the site"
  sort_order  = 1
}

resource "octopusdeploy_tag" "region_north_america" {
  name             = "North America"
  tag_set_id       = octopusdeploy_tag_set.region.id
  tag_set_space_id = var.space_id
  color            = "#2E5C8A"
  sort_order       = 1
}

resource "octopusdeploy_tag" "region_asia" {
  name             = "Asia"
  tag_set_id       = octopusdeploy_tag_set.region.id
  tag_set_space_id = var.space_id
  color            = "#8A2E5C"
  sort_order       = 2
}

resource "octopusdeploy_tag_set" "facility_type" {
  space_id    = var.space_id
  name        = "FacilityType"
  description = "Type of facility"
  sort_order  = 2
}

resource "octopusdeploy_tag" "facility_type_production" {
  name             = "Production"
  tag_set_id       = octopusdeploy_tag_set.facility_type.id
  tag_set_space_id = var.space_id
  color            = "#36A64F"
  sort_order       = 1
}

resource "octopusdeploy_tag" "facility_type_testing" {
  name             = "Testing"
  tag_set_id       = octopusdeploy_tag_set.facility_type.id
  tag_set_space_id = var.space_id
  color            = "#F39C12"
  sort_order       = 2
}

resource "octopusdeploy_tag_set" "deployment" {
  space_id    = var.space_id
  name        = "Deployment"
  description = "Deployment-related tags"
  sort_order  = 3
}

resource "octopusdeploy_tag" "deployment_lead_site" {
  name             = "LeadSite"
  tag_set_id       = octopusdeploy_tag_set.deployment.id
  tag_set_space_id = var.space_id
  color            = "#E74C3C"
  sort_order       = 1
}

resource "octopusdeploy_tag_set" "capacity" {
  space_id    = var.space_id
  name        = "Capacity"
  description = "Capacity class of the site"
  sort_order  = 4
}

resource "octopusdeploy_tag" "capacity_high" {
  name             = "High"
  tag_set_id       = octopusdeploy_tag_set.capacity.id
  tag_set_space_id = var.space_id
  color            = "#7D3C98"
  sort_order       = 1
}

resource "octopusdeploy_tag" "capacity_standard" {
  name             = "Standard"
  tag_set_id       = octopusdeploy_tag_set.capacity.id
  tag_set_space_id = var.space_id
  color            = "#5D6D7E"
  sort_order       = 2
}
