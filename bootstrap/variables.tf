variable "region" {
  type    = string
  default = "ca-central-1"
}

variable "state_bucket_name" {
  type        = string
  description = "Globally unique name for the Terraform state bucket"
}

variable "github_repository" {
  type        = string
  description = "GitHub repository allowed to assume the roles, as owner/name"
}

variable "github_environment" {
  type        = string
  default     = "aws-dev"
  description = "Protected GitHub environment allowed to apply and destroy"
}

variable "create_oidc_provider" {
  type        = bool
  default     = true
  description = "Set to false if your account already has a GitHub OIDC provider"
}
