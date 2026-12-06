variable "octopus_url" {
  description = "Octopus URL as seen from the VM"
  type        = string
  default     = "http://localhost:8080"
}

variable "octopus_api_key" {
  description = "Admin API key. Passed as TF_VAR_octopus_api_key by track setup."
  type        = string
  sensitive   = true
}

variable "space_id" {
  description = "The sandbox uses the Default space"
  type        = string
  default     = "Spaces-1"
}

variable "image_registry" {
  description = "Registry the Photo image is pulled from. The image is prebuilt by the demo's workflow."
  type        = string
  default     = "ghcr.io/octopussolutionsengineering"
}

variable "gitea_internal_url" {
  description = "Gitea URL as seen from the Octopus container"
  type        = string
  default     = "http://gitea:3000"
}

variable "gitea_username" {
  description = "Gitea user that owns the lab repositories and the Helm chart registry"
  type        = string
  default     = "admin"
}

variable "gitea_password" {
  description = "Gitea password. Passed as TF_VAR_gitea_password by track setup."
  type        = string
  sensitive   = true
}

variable "developer_user_id" {
  description = "ID of the learner's restricted user, created by track setup before this apply"
  type        = string
}
