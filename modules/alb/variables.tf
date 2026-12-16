variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC where the load balancer lives"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnets for the ALB (at least two, in different AZs)"
  type        = list(string)
}

variable "health_check_path" {
  description = "Path the ALB uses to check target health"
  type        = string
  default     = "/"
}