variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-south-1"
}

variable "environment" {
  description = "Environment name (dev or prod)"
  type        = string
  default     = "prod"
}

variable "project_name" {
  description = "Prefix used for naming resources"
  type        = string
  default     = "aws-tf-infra"
}