# Read by track setup (agent target configuration) and by challenge scripts.

output "environment_ids" {
  value = {
    sqa                  = octopusdeploy_environment.sqa.id
    uat                  = octopusdeploy_environment.uat.id
    lead_site_production = octopusdeploy_environment.lead_site_production.id
    production           = octopusdeploy_environment.production.id
  }
}

output "tenant_ids" {
  value = local.tenant_ids
}

output "photo_project_id" {
  value = octopusdeploy_project.photo.id
}

output "helm_feed_id" {
  value = octopusdeploy_helm_feed.charts.id
}

output "facility_production_tag" {
  value = octopusdeploy_tag.facility_type_production.canonical_tag_name
}
