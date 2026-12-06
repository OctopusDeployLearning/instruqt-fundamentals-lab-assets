# Applied once by track_scripts/setup-track-image, against the sandbox's own
# Octopus instance, in the Default space. Adapted from the Fundamentals demo's
# infrastructure (fundamentals-demo-infra), so the lab uses the same names,
# variables and injected failure as the demo.

terraform {
  required_version = ">= 1.5"

  required_providers {
    octopusdeploy = {
      source  = "OctopusDeploy/octopusdeploy"
      version = "~> 1.19"
    }
  }
}

provider "octopusdeploy" {
  address  = var.octopus_url
  api_key  = var.octopus_api_key
  space_id = var.space_id
}
