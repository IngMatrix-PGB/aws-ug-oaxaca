variable "region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}
variable "environment" {
  description = "Environment name (development, staging, production)"
  type        = string
  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "Environment must be one of: development, staging, production"
  }
}
variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "aws-oaxaca"
}
variable "project" {
  description = "Project name"
  type        = string
  default     = "demo"
}
variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.64.0.0/20"
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "VPC CIDR must be a valid CIDR block (e.g., 10.0.0.0/16)."
  }
}
variable "allowed_ssh_cidrs" {
  description = "List of CIDR blocks allowed for SSH access. WARNING: Using 0.0.0.0/0 exposes SSH to the internet"
  type        = list(string)
  default     = ["0.0.0.0/0"]
  validation {
    condition     = length(var.allowed_ssh_cidrs) > 0
    error_message = "At least one SSH CIDR block must be specified."
  }
}
variable "db_name" {
  description = "Database name"
  type        = string
  sensitive   = true
}
variable "db_username" {
  description = "Database master username"
  type        = string
  sensitive   = true
}
variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
  validation {
    condition     = can(regex("^[a-z0-9]+\\.[a-z0-9]+$", var.instance_type))
    error_message = "Instance type must be a valid AWS instance type (e.g., t3.micro, t3.small)."
  }
}

variable "docker_image" {
  description = "Docker image URI (registry/repo@digest or registry/repo:tag)"
  type        = string
  default     = ""
}
variable "tags_common" {
  description = "Common tags for all resources"
  type        = map(string)
  default = {
    Project     = "aws-ug-oaxaca"
    Environment = "development"
    Owner       = "Pablo Galeana Bailey"
    ManagedBy   = "Terraform"
  }
}
