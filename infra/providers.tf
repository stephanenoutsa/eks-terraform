provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "eks-demo"
      ManagedBy = "terraform"
    }
  }
}
