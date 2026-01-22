variable "region" {
  description = "AWS Region"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "project" {
  description = "Project name"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  
  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "VPC CIDR must be a valid CIDR block (e.g., 10.0.0.0/16)."
  }
}

variable "allowed_ssh_cidrs" {
  description = "List of CIDR blocks allowed for SSH access. WARNING: Using 0.0.0.0/0 exposes SSH to the internet"
  type        = list(string)
  default     = []
  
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
  description = "Docker image URI"
  type        = string
  default     = ""
}

variable "tags_common" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}

variable "create_ecr" {
  description = "Si true, crea el ECR; si false, se asume existente y solo se consulta"
  type        = bool
  default     = false
}

variable "ecr_repository_name" {
  description = "Nombre del repositorio ECR (existente o a crear si create_ecr=true)"
  type        = string
  default     = "umma-dev-aws-app"
  
  validation {
    condition     = can(regex("^[a-z0-9](?:[._-]?[a-z0-9]+)*$", var.ecr_repository_name))
    error_message = "ECR repository name must follow AWS naming conventions (lowercase alphanumeric, dots, dashes, underscores)."
  }
}
