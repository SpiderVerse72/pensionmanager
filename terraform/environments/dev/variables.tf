variable "aws_region" {
  description = "AWS region to deploy resources into."
  type        = string
  default     = "eu-west-1"
}

variable "project_name" {
  description = "Project name used for resource naming and tagging."
  type        = string
  default     = "pension-manager"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "dev"
}

variable "allowed_mysql_cidr_blocks" {
  description = "CIDR blocks allowed to connect to MySQL. Use a /32 public IP for local access."
  type        = list(string)

  validation {
    condition     = length(var.allowed_mysql_cidr_blocks) > 0
    error_message = "At least one allowed MySQL CIDR block must be provided."
  }
  default = ["79.97.161.16/32"]
}

variable "db_identifier" {
  description = "RDS instance identifier."
  type        = string
  default     = "pension-manager-dev-mysql"
}

variable "db_name" {
  description = "Initial database name."
  type        = string
  default     = "dev_db"
}

variable "db_username" {
  description = "RDS master username."
  type        = string
  default     = "admin"
  sensitive   = true
}

variable "db_instance_class" {
  description = "RDS instance class."
  type        = string
  default     = "db.t3.micro"
}

variable "db_allocated_storage" {
  description = "Allocated RDS storage in GB."
  type        = number
  default     = 20
}

variable "db_engine_version" {
  description = "MySQL engine version."
  type        = string
  default     = "8.0"
}

variable "db_publicly_accessible" {
  description = "Whether the RDS instance should be publicly accessible."
  type        = bool
  default     = true
}

variable "db_skip_final_snapshot" {
  description = "Whether to skip final snapshot when destroying the DB."
  type        = bool
  default     = true
}

variable "db_backup_retention_period" {
  description = "Backup retention period in days."
  type        = number
  default     = 0
}
