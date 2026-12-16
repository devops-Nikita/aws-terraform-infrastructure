variable "name" {
  description = "Name prefix for resources"
  type        = string
}

variable "vpc_id" {
  description = "VPC where the database lives"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnets for the database (at least two, in different AZs)"
  type        = list(string)
}

variable "allowed_sg_ids" {
  description = "Security groups allowed to connect to MySQL (for example the app servers)"
  type        = list(string)
}

variable "engine_version" {
  description = "MySQL engine version"
  type        = string
  default     = "8.0"
}

variable "instance_class" {
  description = "Database instance size"
  type        = string
  default     = "db.t3.micro"
}

variable "allocated_storage" {
  description = "Storage in GB"
  type        = number
  default     = 20
}

variable "db_name" {
  description = "Name of the initial database"
  type        = string
  default     = "appdb"
}

variable "username" {
  description = "Master username"
  type        = string
  default     = "admin"
}

variable "multi_az" {
  description = "Run a standby copy in another AZ (higher availability, higher cost)"
  type        = bool
  default     = false
}

variable "backup_retention_period" {
  description = "Days to keep automated backups"
  type        = number
  default     = 7
}

variable "skip_final_snapshot" {
  description = "Skip the final snapshot when the database is destroyed"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Block accidental deletion"
  type        = bool
  default     = false
}