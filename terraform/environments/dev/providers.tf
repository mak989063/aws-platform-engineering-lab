provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "aws-platform-engineering-lab"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}