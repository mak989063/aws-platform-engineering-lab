# AWS Platform Engineering Lab
# Infrastructure resources will be added incrementally.

module "networking" {
  source = "../../modules/networking"

  vpc_cidr     = "10.0.0.0/16"
  project_name = "aws-platform-engineering-lab"
  environment  = var.environment
  subnets      = var.subnets

}
