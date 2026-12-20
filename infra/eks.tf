module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = var.cluster_name
  kubernetes_version = var.kubernetes_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  endpoint_public_access = true

  # EKS already encrypts Kubernetes secrets with an AWS-managed key. A custom
  # KMS key would make whoever runs Terraform its administrator: the plan role
  # in PRs, the apply role on merge, so every plan would show a policy change.
  create_kms_key    = false
  encryption_config = null

  # Terraform only talks to AWS APIs here, never to the Kubernetes API,
  # so the pipeline roles don't need cluster access. Only you do.
  enable_cluster_creator_admin_permissions = false

  access_entries = {
    admin = {
      principal_arn = var.admin_principal_arn
      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }

  addons = {
    coredns = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
    }
  }

  eks_managed_node_groups = {
    system = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = ["t3.large"]

      min_size     = 2
      max_size     = 3
      desired_size = 2
    }
  }

  # Karpenter-launched nodes will use the same node security group
  node_security_group_tags = {
    "karpenter.sh/discovery" = var.cluster_name
  }
}
