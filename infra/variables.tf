variable "aws_region" {
  description = "AWS region where resources will be created."
  type        = string
  default     = "sa-east-1"
}

variable "project_name" {
  description = "Project name used to identify and name resources."
  type        = string
  default     = "aws-time-machine"
}

variable "environment" {
  description = "Environment associated with the resources."
  type        = string
  default     = "dev"
}

variable "s3_bucket_name" {
  description = "Optional globally unique S3 bucket name. When null, a name is generated from the project, account, region, and environment."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.s3_bucket_name == null || length(var.s3_bucket_name) >= 3
    error_message = "s3_bucket_name must contain at least 3 characters when provided."
  }
}
