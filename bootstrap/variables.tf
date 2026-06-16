variable "aws_region" {
  description = "AWS region for bootstrapping resources"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for naming bootstrap resources"
  type        = string
  default     = "pavan-kumar"
}

variable "bucket_name" {
  description = "Name of the S3 bucket for Terraform state storage"
  type        = string
  default     = "pavan-kumar-tfstate-bucket"
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table for Terraform state locking"
  type        = string
  default     = "pavan-kumar-tfstate-lock"
}
