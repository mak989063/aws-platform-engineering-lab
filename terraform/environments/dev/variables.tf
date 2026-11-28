variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "subnets" {
  description = "Subnet configurations for the development VPC"

  type = map(object({
    cidr = string
    az   = string
  }))
}