variable "region" {
  type    = string
  default = "ca-central-1"
}

variable "state_bucket_name" {
  type        = string
  description = "Globally unique name for the Terraform state bucket"
}

variable "github_sub_prefix" {
  type        = string
  description = "Your repository's OIDC subject prefix: gh api repos/OWNER/REPO/actions/oidc/customization/sub --jq .sub_claim_prefix"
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
