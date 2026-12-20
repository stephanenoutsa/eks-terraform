variable "region" {
  type    = string
  default = "ca-central-1"
}

variable "cluster_name" {
  type    = string
  default = "eks-demo"
}

variable "kubernetes_version" {
  type        = string
  description = "A version currently in EKS standard support"
  default     = "1.36"
}

variable "admin_principal_arn" {
  type        = string
  description = "IAM role or user ARN that gets cluster admin access (you)"
}
