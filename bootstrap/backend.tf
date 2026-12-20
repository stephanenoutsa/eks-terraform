terraform {
  backend "s3" {
    bucket       = "snk-eks-terraform-state-bucket"
    key          = "bootstrap/terraform.tfstate"
    region       = "ca-central-1"
    encrypt      = true
    use_lockfile = true
  }
}
