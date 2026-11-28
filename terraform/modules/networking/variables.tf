variable "vpc_cidr" {
  description = "CIDR block for the custom VPC"
  type        = string
}

variable "project_name" {
  description = "Name of the platform engineering project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "subnets" {
  description = "Map of subnet configurations including CIDR and Availability Zone"

  type = map(object({
    cidr = string
    az   = string
  }))
}

