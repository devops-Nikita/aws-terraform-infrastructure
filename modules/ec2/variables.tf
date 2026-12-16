variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC where the instance lives"
  type        = string
}

variable "subnet_id" {
  description = "Subnet for the instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "root_volume_size" {
  description = "Root disk size in GB"
  type        = number
  default     = 8
}

variable "allowed_sg_ids" {
  description = "Security groups allowed to reach port 80 (for example a load balancer)"
  type        = list(string)
  default     = []
}